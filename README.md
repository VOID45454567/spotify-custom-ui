# VOID Spotify

VOID Spotify is a minimalist monochrome Spicetify customization for Windows. Phase 1 provides a CSS-first visual foundation and cautious PowerShell tooling.

## Requirements

- Windows PowerShell
- Spicetify installed separately and available on `PATH`
- Git for repository work

## Structure

`theme/` contains `color.ini` and `user.css`; `extensions/` contains disabled extension placeholders; `scripts/` contains non-destructive validation and confirmation-gated deployment tools; `docs/` contains design and roadmap documentation.

## Validate

From the repository root:

```powershell
.\scripts\validate.ps1
```

## Install, Apply, and Restore

Run `.\scripts\install.ps1` to detect Spicetify and resolve its paths. To deploy after reviewing the plan, run `.\scripts\install.ps1 -Apply` and type `APPLY` when prompted. The script copies only the VOID theme files and does not activate the theme or run `spicetify apply`.

To remove only the deployed VOID theme later, run `.\scripts\restore.ps1 -ConfirmLive` and type `RESTORE`. Live changes always require explicit confirmation; no script changes Spotify automatically without it.

## Development

Start Spotify with VOID already applied, then run `.\scripts\dev.ps1` and type `DEV`. The script synchronizes repository changes to `theme/color.ini` and `theme/user.css` only, while Spicetify’s supported `watch -s -l` mode refreshes the active theme. Let Codex or the developer edit files in `theme/`, observe the changes in Spotify, and press `Ctrl+C` to stop. Repository files remain the source of truth.
