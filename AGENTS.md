# Repository Guidelines

## Project Overview

VOID Spotify is a minimalist monochrome Spicetify customization for Windows. The repository is the source of truth; files copied into a user’s Spicetify installation are deployed copies.

## Project Structure

- `theme/` — Spicetify theme files such as `color.ini` and `user.css`.
- `extensions/` — optional custom Spicetify JavaScript extensions.
- `scripts/` — PowerShell install, apply, validation, and restore tooling.
- `docs/` — design documentation, roadmap, and screenshots.
- `.agents/skills/` — future project-specific Codex skills.

## Design Principles

Use a strict monochrome UI: background `#0C0C0C`, surface `#141414`, hover `#1C1C1C`, selected `#242424`, primary text `#E6E6E6`, and secondary text `#888888`. Do not use Spotify green, colorful UI gradients, or unnecessary decoration. Keep album artwork in its original colors. Prioritize readability, compact layout, and visual consistency. See [`docs/DESIGN.md`](docs/DESIGN.md).

## Development Rules

- Inspect existing files before making changes.
- Use the smallest toolchain that solves the problem: Spicetify, CSS, optional JavaScript, PowerShell, and Git.
- Prefer CSS for visual work; use JavaScript only for behavior CSS cannot provide.
- Never invent Spicetify APIs or unverified CSS selectors.
- Avoid broad selectors that could hide essential Spotify controls.
- Preserve Search, Library, Playlists, Queue, Player, and playback functionality.
- Keep repository files as the source of truth; deployed installation files are copies.
- Never overwrite user settings or existing extensions without permission.
- Do not hard-code drive letters such as `C:` or `H:`. Future scripts must discover Spicetify paths dynamically.
- Live Spotify or Spicetify installation changes require explicit user approval.

## Workflow

1. Briefly explain the planned changes.
2. Implement the smallest working change.
3. Validate the result with static checks and, when applicable, manual inspection or screenshots.
4. Report modified files and remaining risks.
5. Keep changes reversible.

## Git Guidelines

Use focused, imperative commit subjects (for example, `docs: define VOID Spotify project baseline`). Keep unrelated work separate. Pull requests should describe the change, list validation performed, link any issue, and include screenshots for visual changes. Review staged files before committing and exclude secrets, local paths, caches, and generated files.

## Security and Deployment

Never commit credentials, tokens, local machine configuration, or live-installation artifacts. Deployment scripts must be drive-letter independent and should provide restore tooling where they change user files. Do not modify a live Spotify installation without explicit approval.
