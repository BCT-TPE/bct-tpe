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
| Primary | BCT Blue | `#0092D7` | Links, the Contact button, hero accents, blue labels, dots |
| Primary | Deepsea | `#0042B7` | Large blue fields, approved gradients. Not a substitute for a small blue label |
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

Approved gradients only: `#0042B7` to `#052870`, `#0042B7` to `#0092D7`, `#0092D7` to `#C2F1FF`.
Tints of the palette are allowed. Pink, peach, and red are not brand colours.

### How to apply colour

- Page background is Paper `#FAF8F5`, not pure white and not the old `#F7F4EF`.
- Cards, chips, and buttons stay white. Do not flood them with Paper.
- A blue label uses BCT Blue `#0092D7`. Deepsea is for large fields and gradients, not for swapping a small label that should read as the brand blue. The After pill on Middle Platform is BCT Blue.
- The active nav tab, its underline, and the open dropdown item are BCT Blue. Not Deepsea, and not the old `#0A7BC4`.
- Scroll cues such as "Keep scrolling" use Ash `#191D1F`, not Deepsea and not BCT Blue.
- The Contact button stays BCT Blue with white type. Leave it.
- On a dark page, small labels stay BCT Blue. Deepsea on a dark ground is worse.
- Header background matches the surface it sits on. Middle Platform header is the hero canvas `#F3F4F6`. It is not a contrasting bar, and content must not show through it.
- Service-card clay colours (`#E8996B`, `#E3C065`, `#9B8ECF`, `#7FB4D9`, `#E493A4`, `#93C07F`) belong to those photographs only.

Homepage and `/life/` tokens:

```css
--blue: #0092D7;
--blue-deep: #0042B7;
--ink: #191D1F;
--paper: #FAF8F5;
```

Shared case-study tokens in `bct-system.css` use the same blue, Deepsea, and Paper. `--bct-ink` is still `#1A1A1A` and should move to Ash when that shell is next touched.

## 2. Type

English is Poppins. Chinese stays PingFang TC, then Noto Sans TC. No other family: not General Sans, not Space Grotesk, not a serif. NOVA is the only page that keeps its own fonts.

Tags are sentence case. Do not set `text-transform: uppercase` on an eyebrow, a pill, a case tag, or a section label. Wide tracking that only existed to space out capitals comes off with the capitals.

Body, headings, and tags on mobile stay at 12px or larger. Anything smaller is listed, not shipped as a size.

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
| Eyebrow | 12px, uppercase, 2px tracking | 600 | 1 |

Running paragraphs on one page share one size. A hero lede may step up to 20px, once. Eyebrows, pills, and card captions are not body copy.

Fitting stays off `body.bct-scale`. Do not fold it into the shared scale without a reason.

### Mobile

Breakpoint for the hamburger shell is 760px. Story layout tightens again at 640px.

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
- Header background is the page surface, opaque. Middle Platform uses `#F3F4F6` because that is the hero canvas.
- Homepage story on a phone: the gap under the header equals the gap between the copy and the dot indicator. `fitStory()` sets this. Do not hard-code a smaller bottom gap.
- A label must not leave one word alone on a line. Widen the text block. The Channels line is one line from 581px up, and "Dealer portal · Stores ·" / "Online · App" below that.
- Middle Platform challenge cards are horizontal. Image on the left (168px), full sentence on the right. No line clamp.
- Do not put a caption on top of the picture it describes. Image and text sit side by side, or the text sits below.

## 4. Check, 17 Dec 2026

Checked against the local preview. Not pushed.

| Page | Result |
| --- | --- |
| Homepage `index.html` | Poppins, Paper, Ash, BCT Blue, menu size, and scroll cue match. Header is Paper. Mobile vertical padding is 16px. |
| `/life/` | Same tokens and menu size as the homepage. Header is still `#FFFFFF` on Paper. |
| Middle Platform | Header matches the hero `#F3F4F6`. Logo sits beside the hamburger. Challenge cards are horizontal and show the full sentence. After is BCT Blue. Channels no longer leaves "App" on its own line. |
| Other case studies on `bct-system.css` | Blue, Paper, and Poppins match the shell. Mobile menu is still the larger clamp. Header is still transparent, so content can pass under the logo. Logo position now matches Middle Platform. |
| Drug Review, DCF, FLIR | Own palettes. Leave them. |
| Design Team | Poppins, Paper `#FAF8F5`, BCT Blue. Tags are sentence case. Mobile menu is 24px. Page art colours are unchanged. |
| NOVA | Own type stays. Nav blue, dropdown, and Contact button are BCT Blue. |
| `clay-world-b.html` | Old prototype. Not part of the live shell. |

Open mismatches, in the order to fix them:

1. `/life/` header is still white on a Paper page. Homepage header now matches Paper.
2. Case-study headers other than Middle Platform are transparent.
3. Case-study mobile menu now matches the homepage: 24px titles, 16px items.
4. `--bct-ink` is `#1A1A1A`. Homepage ink is Ash `#191D1F`.
