# homebrew-tap

Homebrew formulae for [sshcfg](https://github.com/jpapenfuss/sshcfg), a terminal UI for `~/.ssh/config`.

```sh
brew install jpapenfuss/tap/sshcfg
```

`brew upgrade sshcfg` gets a newer version.

## New release

Put the new version in `url` and the file's checksum in `sha256`, both in `Formula/sshcfg.rb`. GitHub shows the checksum next to the file on the release page. Push, and the test installs it on macOS and Linux.
