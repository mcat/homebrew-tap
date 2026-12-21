# Homebrew tap for windfall

[windfall](https://github.com/mcat/windfall) turns a plain-language request into one zsh command, and you approve it before it runs. It needs macOS 27 on an Apple silicon Mac with Apple Intelligence turned on.

```sh
brew install mcat/tap/windfall
windfall doctor
```

The formula installs the built binary from the windfall release, so it needs no Xcode. To update, run `brew upgrade windfall`. To remove it, run `brew uninstall windfall`.

## Security

Report a problem with the formula or the release it installs privately, as windfall's [SECURITY.md](https://github.com/mcat/windfall/blob/main/SECURITY.md) describes.

## Licence

The formula is under the Apache License 2.0, as windfall is; see [LICENSE](LICENSE).
