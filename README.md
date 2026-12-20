# homebrew-playpen

The Homebrew tap for [playpen](https://github.com/jaimebuildsthings/playpen):
`pen` runs a coding agent in a locked-down container on a git repo.

## Install

```sh
brew tap jaimebuildsthings/playpen
brew trust --tap jaimebuildsthings/playpen
brew install pen
```

Homebrew loads formulae only from taps you trust, so `brew trust` comes
before the install.

`pen` is built from source, so Homebrew fetches Rust for the build. To build
the latest `main` instead of the latest release:

```sh
brew install --HEAD jaimebuildsthings/playpen/pen
brew upgrade --fetch-HEAD pen   # later, to update it
```

`pen` needs Podman, which the formula leaves to you so that Podman Desktop
works too: `brew install podman` if you have neither. See playpen's README for
setting up its Podman machine.

## Releases

Releases are automatic. When a pull request merges into playpen's `main` and
its tests pass, playpen's release job picks the next version from the
Conventional Commit titles, tags it, and commits the new tag and revision to
`Formula/pen.rb` here. Don't edit the formula by hand; see
`.github/scripts/release` in playpen.
