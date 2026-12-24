#!/usr/bin/env bash
# Usage: npm run deploy [-- --dry-run]
# Publishes origin/release to production, whichever branch is checked out.
# Reads S3_BUCKET, CLOUDFRONT_DISTRIBUTION_ID and SITE_URL from the environment, or from .env.deploy.
set -euo pipefail
cd "$(dirname "$0")/.."

# The file is skipped when S3_BUCKET is already set, so it cannot redirect an explicit target to production.
if [ -z "${S3_BUCKET:-}" ] && [ -f .env.deploy ]; then
  . ./.env.deploy
fi
: "${S3_BUCKET:?S3_BUCKET is required}"
: "${CLOUDFRONT_DISTRIBUTION_ID:?CLOUDFRONT_DISTRIBUTION_ID is required}"
: "${SITE_URL:?SITE_URL is required}"

dry_run=false
case "$*" in
  '') ;;
  --dry-run) dry_run=true ;;
  *) echo "Unknown option: $* (only --dry-run is supported)" >&2; exit 2 ;;
esac
# "npm run deploy --dry-run", without "--", keeps the flag for npm and passes nothing to this script.
if [ "${npm_config_dry_run:-}" = true ]; then dry_run=true; fi

s3() {
  if "$dry_run"; then aws s3 "$@" --dryrun; else aws s3 "$@" --no-progress; fi
}

if ! aws sts get-caller-identity >/dev/null; then
  echo "AWS login is missing or expired. Run: aws sso login" >&2
  exit 1
fi

# The full ref name skips a tag called release. The commit is fixed here, so a later fetch cannot swap it.
git fetch --quiet origin +refs/heads/release:refs/remotes/origin/release
commit=$(git rev-parse --verify refs/remotes/origin/release)
version=$(git log -1 --format='%h %s' "$commit")

site=$(mktemp -d)
live=$(mktemp)
trap 'rm -rf "$site" "$live"' EXIT

# Only committed files of release go out, never anything lying around in this folder.
git archive "$commit" | tar -x -C "$site"
rm -rf "$site/motion" "$site/scripts" "$site/package.json"
find "$site" -mindepth 1 -name '.*' -prune -exec rm -rf {} +
find "$site" -name '*.md' -delete

# The last step deletes whatever release does not have, so first check that the bucket holds this site.
canonical=$(grep -o 'rel="canonical" href="[^"]*"' "$site/index.html" || true)
if [ -z "$canonical" ] || ! aws s3 cp "s3://$S3_BUCKET/index.html" - | grep -F "$canonical" >/dev/null; then
  echo "index.html in release and in s3://$S3_BUCKET must have the same canonical URL. Nothing was uploaded." >&2
  exit 1
fi

echo "==> Uploading $version"
target="s3://$S3_BUCKET/"
# Everything is uploaded every time: on a rollback, sync would skip a changed file that kept its size.
# Assets go first and pages last, so a page never points at a file that is not there yet.
s3 cp "$site" "$target" --recursive \
  --exclude '*.html' --exclude '*.css' --exclude '*.js' --exclude '*.xml' --exclude '*.txt' \
  --cache-control "public,max-age=86400"
s3 cp "$site" "$target" --recursive \
  --exclude '*' --include '*.css' --include '*.js' --include '*.xml' --include '*.txt' \
  --cache-control no-cache
s3 cp "$site" "$target" --recursive --exclude '*' --include '*.html' --cache-control no-cache

echo "==> Removing files that release no longer has"
# --size-only keeps sync from uploading again without the cache headers set above.
s3 sync "$site" "$target" --delete --size-only

if "$dry_run"; then
  echo "==> Dry run finished, nothing was changed"
  exit 0
fi

echo "==> Clearing the CloudFront cache"
invalidation_id=$(aws cloudfront create-invalidation \
  --distribution-id "$CLOUDFRONT_DISTRIBUTION_ID" --paths '/*' \
  --query Invalidation.Id --output text)
aws cloudfront wait invalidation-completed \
  --distribution-id "$CLOUDFRONT_DISTRIBUTION_ID" --id "$invalidation_id"

echo "==> Verifying $SITE_URL"
while IFS= read -r -d '' file; do
  path=${file#"$site"/}
  curl -fsS --max-time 60 --retry 3 -o "$live" "${SITE_URL%/}/${path// /%20}"
  if ! cmp -s "$live" "$file"; then
    echo "Live $path does not match release" >&2
    exit 1
  fi
done < <(find "$site" -type f \( -name '*.html' -o -name '*.css' -o -name '*.js' -o -name '*.xml' -o -name '*.txt' \) -print0)
echo "==> Deployed $version to $SITE_URL"
