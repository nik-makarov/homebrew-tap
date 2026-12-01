# Development journal

## 2026-12-01

SSH Tunnel Manager joined the tap. The application's release workflow published
the source archive for v1.0.0 and added `Formula/ssh-tunnel-manager.rb`. The
tap's macOS CI built the app from source, ran its formula test, and passed the
strict online audit. [Release](https://github.com/nik-makarov/ssh-tunnel-manager-for-macos/releases/tag/v1.0.0) · [Tap CI](https://github.com/nik-makarov/homebrew-tap/actions/runs/46744700300)

## 2026-11-13

- Created the tap for cdd. The cdd release workflow generates the formula from
  the versioned source archive. The tap's macOS workflow checks every formula.
- Added an explicit `brew update` before CI builds. The runner had Go 1.27.3,
  while cdd required 1.27.4.
- Removed the explicit version from the cdd formula and fixed its upstream
  generator. Homebrew infers the version from the source URL, as required by
  the strict audit for this formula.
