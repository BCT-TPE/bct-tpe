# DESIGN.md — BCT Taipei Visual Guidelines 2026

Local preview decisions through 17 Dec 2026. Use this file to check a page before calling it done.
Tokens live in the homepage `:root` and in `bct-system.css`.

Out of this check:

- NOVA (`work/Claude/BCT Taipei Dark.html`) keeps its own type. Its nav blue is BCT Blue.
- Design Team (`design/index.html`) uses Poppins and the shared blue. Its page art keeps its own colours.
- Drug Review AI, Dynamic Cycling Fit, and FLIR keep their own palettes. Drug Review's content blue stays `#0A7BC4`.
- Clay service-card photographs stay the original clay images. Their field colours are part of the photo, not UI colour.

## 1. Colour

### Palette

| Role | Name | Hex | Use |
| --- | --- | --- | --- |
| Primary | BCT Blue | `#0092D7` | Links, the Contact button, hero accents, blue labels, dots, large blue fields |
| Primary | Noctics | `#0B0D0E` | Near-black marks inside the logo |
| Primary | White | `#FFFFFF` | Cards, chips, buttons on a coloured field |
| Secondary | Midnight | `#052870` | Text or illustration, always with a primary |
| Secondary | Pine | `#76990A` | Text or illustration, always with a primary |
| Secondary | Plum | `#513787` | Text or illustration, always with a primary |
| Secondary | Charcoal | `#3B4144` | Secondary text |
| Secondary | Ash | `#191D1F` | Headings, body on light surfaces, scroll cues |
| Secondary | Clay | `#EFEFEF` | Soft illustration fields |
| Spot | Solar | `#FFD942` | Small doses only. Not a large field |
| Spot | Ice | `#B2F5F5` | Small doses only. Not a large field |
| Surface | Paper | `#FAF8F5` | Page background on the homepage and `/life/` |

Blue on this site is BCT Blue `#0092D7`. Do not use Deepsea `#0042B7`. A blue gradient may run from `#0092D7` to `#C2F1FF`.
Tints of the palette are allowed. Pink, peach, and red are not brand colours.

### How to apply colour

- Page background is Paper `#FAF8F5`, not pure white and not the old `#F7F4EF`.
- Cards, chips, and buttons stay white. Do not flood them with Paper.
- The Contact button and the current nav item stay BCT Blue `#0092D7`. White type on that button stays.
- Blue labels use BCT Blue `#0092D7`. That includes homepage product kickers, Design Team UX Research and Usability Testing, and Middle Platform After, Middle platform, the tier label, and the 01–04 numbers. The blue How-we-work tags on Design Team stay BCT Blue.
- Grey section labels use `#5D6673`, a step lighter than Charcoal, and still above 4.5:1 on Paper and white. That includes The solution and Design & UX. Drug Review keeps its coral and mint labels. Dynamic Cycling Fit keeps the lime Technology label.
- On Custom Bike the page is `#333333`. Small blue labels use `#C2F1FF`.
- The active nav tab, its underline, and the open dropdown item stay BCT Blue. Not the old `#0A7BC4`.
- Scroll cues such as "Keep scrolling" use Ash `#191D1F`, not BCT Blue.
- Case-study header background matches the screen behind it, including while scrolling from one section to the next. Content must not show through the header. Middle Platform starts on the hero canvas `#F3F4F6`.
- Service-card clay colours (`#E8996B`, `#E3C065`, `#9B8ECF`, `#7FB4D9`, `#E493A4`, `#93C07F`) belong to those photographs only.

Homepage and `/life/` tokens:

```css
--blue: #0092D7;
--blue-deep: #0092D7;
--ink: #191D1F;
--paper: #FAF8F5;
```

Shared case-study tokens in `bct-system.css` use the same blue and Paper. `--bct-blue-deep` is BCT Blue. `--bct-ink` is still `#1A1A1A` and should move to Ash when that shell is next touched.

## 2. Type

English is Poppins. Chinese stays PingFang TC, then Noto Sans TC. No other family: not General Sans, not Space Grotesk, not a serif. NOVA is the only page that keeps its own fonts.

Tags are sentence case. Do not set `text-transform: uppercase` on an eyebrow, a pill, a case tag, or a section label. Wide tracking that only existed to space out capitals comes off with the capitals.

Body, headings, and tags on mobile stay at 12px or larger. Anything smaller is listed, not shipped as a size.
Interface lettering drawn inside a case-study or Design Team illustration is exempt. Those labels scale with the artwork. Do not raise them to 12px if the frame cannot grow with them.

```css
font-family: "Poppins", -apple-system, BlinkMacSystemFont, system-ui, "Segoe UI", Roboto, "PingFang TC", "Noto Sans TC", sans-serif;
```

Heading weight on the homepage stays 700. Story titles keep `letter-spacing: -0.015em`. Do not restyle those.
The homepage `SCROLL` hint and its Coming soon tag stay uppercase. Case-study tags do not.
Nav reads "Case studies". The button reads "Contact us".

### Desktop

Homepage, from 761px up:

| Role | Size | Weight | Line height | Colour |
| --- | --- | --- | --- | --- |
| Hero title | clamp(40px, 5.8vw, 72px) | 700 | 1.08 | Ash |
| Story / section title | clamp(30px, 4.2vw, 52px) | 700 | 1.1 | Ash |
| Story body | clamp(14.5px, 1.4vw, 17px) | 400 | 1.75 | `#454A4D` |
| Section lead | 16px | 400 | 1.7 | `#454A4D` |
| Nav link | 14px | 600 | 1 | `#4F5457` |
| Contact | 12.5px | 700 | 1 | White on BCT Blue |
| Keep scrolling | 14px | 700 | 1 | Ash |

Case studies that use `body.bct-scale`:

| Role | Size | Weight | Line height |
| --- | --- | --- | --- |
| h1, one per page | 40px | 700 | 1.15 |
| h2 | 30px | 700 | 1.2 |
| h3 | 22px | 600 | 1.3 |
| h4 to h6 | 18px | 600 | 1.35 |
| Body, list | 16px (`--bct-body-size`) | 400 | 1.6 |
| Eyebrow | 12px, sentence case | 600 | 1 |

Running paragraphs on one page share one size. A hero lede may step up to 20px, once. Eyebrows, pills, and card captions are not body copy.

Fitting stays off `body.bct-scale`. Do not fold it into the shared scale without a reason.

### Mobile

Hamburger starts at 900px on the homepage, Design Team, and case studies, so the tablet bar does not clip Contact us. Story layout stacks through 1100px: picture above, copy below. Above that, the story title stays on one line. Design Team What we do and How we work use the phone layout from 768px. What we do tabs are 16px / 600 on a phone, and the heading stays 22px.

| Role | Size | Weight | Notes |
| --- | --- | --- | --- |
| Menu item | 24px | 700 | Homepage, `/life/`, and case studies |
| Menu sub item | 16px | 500 | |
| Menu language | 20px | 700 | |
| Hero title | clamp(42px, 11.5vw, 66px) | 700 | At 640px and under |

Case-study body type does not get a second scale on the phone. The same desktop sizes apply. What changes is the menu, the gutter, and stacking.

Case-study menus use the same 24px titles and 16px items.

## 3. Padding and alignment

- Mobile horizontal inset is `6vw`. A section that keeps a desktop `80px` padding on a phone is a bug.
- Where the header uses `max(32px, 6vw)`, the content beside it uses the same inset. Homepage story cards do this.
- Desktop case-study sections use 80px horizontal padding. Do not mix 80px and 6vw on the same breakpoint.
- Logo clear space on the desktop homepage is one logo height. The mark is 32px tall and has 32px before the nav.
- On a phone, the logo sits beside the hamburger, in document order, with the bar gap of 18px. It is not centred. Contact stays at the far end (`margin-left: auto`).
- Header background is the page surface, opaque. Middle Platform uses `#F3F4F6` because that is the hero canvas. Design Team uses Paper `#FAF8F5` once the page has scrolled.
- Homepage story on a phone: the gap under the header equals the gap between the copy and the dot indicator. `fitStory()` sets this. Do not hard-code a smaller bottom gap.
- A label must not leave one word alone on a line. Widen the text block. The Channels line is one line from 581px up, and "Dealer portal · Stores ·" / "Online · App" below that.
- Middle Platform challenge cards are horizontal. Image on the left (168px), full sentence on the right. No line clamp.
- Do not put a caption on top of the picture it describes. Image and text sit side by side, or the text sits below.

## 4. Check, 17 Dec 2026

Checked against the local preview. Not pushed.

| Page | Result |
| --- | --- |
| Homepage `index.html` | Poppins, Paper, Ash, BCT Blue, menu size, and scroll cue match. Header is Paper. Mobile vertical padding is 16px. |
| `/life/` | Same tokens and menu size as the homepage. Header is Paper. Scene names match the homepage sentence case. |
| Middle Platform | Header follows the screen behind it, starting on the hero `#F3F4F6`. Logo sits beside the hamburger. Challenge cards are horizontal and show the full sentence. After, Middle platform, and 01–04 are BCT Blue. Channels no longer leaves "App" on its own line. |
| Other case studies on `bct-system.css` | Blue, Paper, and Poppins match the shell. Each header background matches the screen behind it. Nav reads "Case studies" and "Contact us". |
| Drug Review, DCF, FLIR | Own palettes. Leave them. |
| Design Team | Poppins, Paper `#FAF8F5`, BCT Blue. Tags are sentence case. Mobile menu is 24px. What we do tabs are 16px. The scrolled header is opaque Paper. Page art colours are unchanged. |
| NOVA | Own type stays. Nav blue, dropdown, and Contact button are BCT Blue. |
| `clay-world-b.html` | Old prototype. Not part of the live shell. |

When an i18n key changes, keep the old key in `i18n.js` as well. After any copy change, bump `?v=` on every page that loads that file.

Before publishing, compress images so each file stays under 100KB.

Open mismatches, in the order to fix them:

1. `--bct-ink` is `#1A1A1A`. Homepage ink is Ash `#191D1F`.
