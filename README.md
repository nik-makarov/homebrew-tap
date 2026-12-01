# nik-makarov/tap

Homebrew formulae for cdd and SSH Tunnel Manager. Homebrew verifies each
release archive against its SHA-256 checksum and builds the package from source.

## cdd

Browse directories in the terminal and change into the one you select. cdd
works with zsh and bash on macOS and Linux. Homebrew installs Go for the build.

```sh
brew install nik-makarov/tap/cdd
```

Add the following line to `~/.zshrc`. For bash, use `--init bash` in
`~/.bashrc`. Open a new shell or run the line in your current shell, then type
`cdd` to open the picker.

```sh
eval "$("$(brew --prefix)/bin/cdd" --init zsh)"
```

## SSH Tunnel Manager

Manage SSH port forwards from the macOS menu bar using your existing SSH keys
and `~/.ssh/config`. The app requires Apple Silicon, macOS 13 or later, and
Swift 6 or later from Xcode or the Command Line Tools.

```sh
brew install nik-makarov/tap/ssh-tunnel-manager
open "$(brew --prefix ssh-tunnel-manager)/SSH Tunnel Manager.app"
```

## Upgrades

Run `brew update`, then upgrade the package you use with `brew upgrade cdd`
or `brew upgrade ssh-tunnel-manager`. After upgrading cdd, open a new shell or
rerun the initialization line in your current shell.

## Formula maintenance

Each upstream release workflow publishes its source archive and updates its own
file in `Formula/`. Make packaging changes in the upstream repository so the
next release carries them forward. [cdd releases](https://github.com/nik-makarov/cdd/blob/main/docs/releases.md) · [SSH Tunnel Manager releases](https://github.com/nik-makarov/ssh-tunnel-manager-for-macos#releases)

On pull requests and pushes to `main`, the tap checks the style of every
formula, installs it from source on macOS, runs its tests, and audits it with
`brew audit --strict --online`. [CI workflow](.github/workflows/ci.yml)

## License

The tap uses the [MIT license](LICENSE). Each package is distributed under
its upstream terms.
