# VOID Spotify Agent Guide

## Project and source of truth

VOID Spotify is a modern monochrome music workstation built on Spotify and Spicetify: “Spotify TUI with a mouse.” Modern Spotify TUI clients are the structural inspiration; the interface remains a usable graphical desktop application, not a literal terminal imitation.

The Git repository is authoritative. Edit repository files; files under Spicetify userdata are deployed runtime copies. The stack is Spicetify, CSS, optional JavaScript, PowerShell, and Git. Avoid Node.js, npm, frameworks, package managers, and new dependencies unless a demonstrated need justifies them.

## Before changing implementation

1. Inspect relevant repository files, current CSS/JS, and the working tree.
2. Treat existing manual changes and working behavior as intentional project decisions unless asked otherwise.
3. Make the smallest coherent change and keep it reversible.

Prefer CSS for presentation. Use JavaScript only where CSS cannot provide the required behavior. Never invent Spicetify APIs, CLI commands, or CSS selectors. Verify selectors against installed Spotify DOM, DevTools, current Spicetify documentation, or working project rules before relying on them.

## Visual and CSS practice

Follow [`docs/DESIGN.md`](docs/DESIGN.md): Geist Mono, grayscale interface, dense readable layouts, and TUI-inspired structure. Do not restore UI sections or images the user deliberately removed. Avoid global image filters, generic layout selectors (`*`, `div`, `button`), brittle unverified selectors, and speculative CSS blocks. Broad typography rules may be used deliberately and reviewed for side effects. Keep rules scoped to the intended component.

Preserve playback and essential Spotify behavior, including Search, Library, Playlists, Queue, Player, navigation, and track interaction. Aesthetic changes must not make these unusable.

## Development and live changes

Use project tooling to synchronize `theme/color.ini` and `theme/user.css` from the repository into the deployed VOID theme. Do not edit deployed copies in AppData during normal development. Do not overwrite unrelated themes, extensions, user settings, or configuration. Live Spotify changes require the user’s explicit approval; keep them reversible and use the existing confirmation flow.

## Validation and visual review

For meaningful visual work, check repository structure and relevant syntax where practical, inspect the diff, synchronize through the development workflow when authorized, then inspect Spotify visually and iterate. Static validation cannot establish visual correctness. Do not claim a selector works until its live effect has been checked when that check is available.

## Git and collaboration

Do not commit or push unless explicitly requested. Keep commits focused and separate documentation, tooling, and visual redesign when practical. Exclude secrets, machine-specific paths, caches, generated files, and unrelated screenshots/artifacts unless requested. Use subagents only for independent research or review; the main agent owns integration and final verification.
