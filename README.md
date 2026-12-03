# mkasa/homebrew-tap

Homebrew formulae for mkasa's tools.

```
brew tap mkasa/tap
brew trust mkasa/tap
brew install mkasa/tap/imgcat3
```

Recent Homebrew refuses to load formulae from a third-party tap until you
trust it, so run `brew trust mkasa/tap` once before the first install.

| Formula | Description |
|---|---|
| [imgcat3](https://github.com/mkasa/imgcat3) | Display images in the terminal (kitty graphics, iTerm2, sixel; tmux-friendly) |
| [tdf](https://github.com/mkasa/tdf) | Terminal-based PDF viewer (fork of itsjunetime/tdf; install as `mkasa/tap/tdf`, since homebrew-core has the upstream `tdf`) |
| [twf](https://github.com/mkasa/twf) | Standalone tree view file explorer inspired by fzf (fork of wvanlint/twf) |

The formulae install prebuilt binaries from each project's GitHub Releases.
