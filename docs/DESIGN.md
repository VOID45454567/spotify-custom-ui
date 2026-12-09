# VOID Spotify Design System

VOID Spotify is a compact, readable monochrome customization for Spicetify on Windows. The system should feel quiet and consistent while leaving Spotify’s album artwork expressive.

## Color Tokens

| Token | Value | Usage |
| --- | --- | --- |
| Background | `#0C0C0C` | App shell and page background |
| Surface | `#141414` | Cards, panels, and navigation surfaces |
| Hover | `#1C1C1C` | Hover and focused interactive surfaces |
| Selected | `#242424` | Active navigation, selected rows, and current context |
| Primary text | `#E6E6E6` | Headings, active labels, and essential content |
| Secondary text | `#888888` | Supporting labels, metadata, and inactive content |

## Visual Rules

- Use only black, white, and grayscale UI colors.
- Do not use Spotify-green accents, colorful gradients, or unnecessary decorative effects.
- Preserve album artwork in its original colors; artwork is the intentional exception to the monochrome UI.
- Prefer compact spacing and clear hierarchy over oversized controls or excessive empty space.
- Use `Hover` and `Selected` as distinct states; selected content must remain recognizable without color alone.

## Interaction and Accessibility

Maintain readable contrast between text and surfaces. Keep focus and hover states visible, preserve familiar Spotify affordances, and do not hide or disable Search, Library, Playlists, Queue, or Player controls. Prefer targeted selectors and component-scoped overrides over broad rules.

## Implementation Guidance

Use CSS variables or equivalent shared tokens when supported. Keep visual changes in CSS and introduce JavaScript only for behavior CSS cannot provide. Test navigation, playback, queue interactions, and responsive layouts before deployment.
