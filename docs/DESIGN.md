# VOID Spotify Design Direction

## Vision

VOID is a modern monochrome music workstation built on Spotify through Spicetify: **Spotify TUI with a mouse.** Modern Spotify TUI clients inspire its structure and density. The result should feel like a contemporary desktop workstation and text-first music library, not a terminal costume.

```text
VOID / LIBRARY / ARTISTS / DEFTONES

NAV                 WHITE PONY
> LIBRARY
  SEARCH            #   TITLE                    TIME
  ALBUMS            01  FEITICEIRA               03:09
  ARTISTS           02  DIGITAL BATH             04:15
                    03  ELITE                    04:01

▶ DIGITAL BATH / DEFTONES     02:31 ━━━━━─── 04:15
```

This mockup expresses hierarchy and density; literal ASCII borders are not required.

## Typography

**Geist Mono** is the primary interface font and a defining part of VOID. Use monospace consistently where practical. Keep it compact, readable, neutral, technical, and information-dense. Disable ligatures unless there is a clear usability reason to retain them. Avoid oversized Spotify typography; establish heading hierarchy through weight, spacing, capitalization, and placement before increasing size.

## Color system

VOID’s interface uses grayscale only. The current repository palette in `theme/color.ini` is the implementation baseline; preserve it when documenting or extending tokens unless the user changes it.

| Semantic token | Current value | Use |
| --- | --- | --- |
| Background | `#0C0C0C` | Main canvas |
| Panel / surface | `#141414` | Sidebar, player, and grouped content |
| Hover | `#1C1C1C` | Subtle interactive surface shift |
| Selected | `#242424` | Selected rows and current context |
| Border | `#242424` or a quieter grayscale | Thin pane and section separators |
| Primary text | `#E6E6E6` | Essential content and active labels |
| Secondary text | `#888888` | Metadata and supporting labels |
| Muted text | Below secondary, still readable | Disabled or low-priority details |
| Active / maximum contrast | `#FFFFFF` | Focused action or strongest emphasis, used sparingly |

No Spotify-green accents, colorful gradients, glow, colored shadows, or decorative color. Keep interaction states distinguishable through contrast, borders, or indicators as well as grayscale shifts.

## TUI structure translated to GUI

- Panes become flat sections divided by subtle 1px borders.
- Selected rows use a grayscale highlight and, when useful, a small indicator.
- Navigation is compact and text-first; a `>` marker is optional where it clarifies the active item.
- The bottom player acts as a compact status line.
- Track and library views favor dense rows and tables.
- Breadcrumbs provide filesystem-like context, such as `LIBRARY / ARTISTS / DEFTONES / WHITE PONY`.

Do not reproduce ASCII borders or terminal characters everywhere. Keep mouse targets practical and preserve Spotify’s core interactions.

## Layout

### Sidebar

Move toward a compact text-first hierarchy for navigation, collection, and playlists. Reduce large decorative icons and pills where safely possible. Active state must not rely on color alone; use text contrast, a restrained background, a thin border, or a small marker.

### Content and track lists

Favor information density over large card grids. Use aligned, compact rows for track title, artist, and duration where they improve scanning. Keep headers compact and contextual. Never force rigid columns or remove Spotify behavior when the responsive layout cannot support them.

### Cards and headers

Reduce oversized headers and floating tiles. Prefer flat surfaces, small radii, minimal borders, near-zero shadows, and compact spacing. Use breadcrumb/context, a compact title, and supporting metadata to establish hierarchy.

### Player

Move toward a short status-bar layout with compact metadata and controls, a thin progress indicator, and optional very small or absent artwork. Avoid large pills and redundant artwork. Keep playback, seeking, volume, queue, and other essential controls usable.

## Interaction states

- Hover: a subtle grayscale surface shift.
- Selected: a clearer grayscale surface plus optional thin border or marker.
- Focus: visibly indicated without bright color.
- Disabled: muted but legible.

## Imagery

Artwork is content, not interface chrome, and may remain in its original colors as the primary visual contrast against the monochrome UI. Avoid redundant artwork in multiple places. Some artwork, sections, and Now Playing UI have already been removed by user choice; do not restore them automatically. Future optional artwork modes may be color, grayscale, or hidden/minimal. If added, grayscale must be opt-in and scoped to artwork rather than applied globally.

## Density, spacing, and motion

Show more useful library content through compact headers, consistent row heights, smaller controls, aligned metadata, and reduced empty space. Do not shrink mouse hit targets until interaction becomes frustrating. Keep the interface stable and quiet: avoid unnecessary transitions, scaling, bouncing, and card elevation. Retain functional Spotify motion when removing it risks instability.

## Anti-patterns

Avoid retro DOS styling, cyberpunk, hacker green, Matrix motifs, CRT effects, ASCII cosplay, colorful Spotify skins, generic minimalist web styling, giant typography, oversized cards, glow, dramatic shadows, excessive rounding, and decoration without a functional purpose.

## Future ideas

Explore a compact text-first sidebar, denser library/table views, breadcrumb navigation, a reduced-height player, and optional artwork presentation modes. Treat these as direction, not permission to implement them all at once. Playback functionality and readability take priority over density, then visual consistency and TUI-inspired aesthetics.
