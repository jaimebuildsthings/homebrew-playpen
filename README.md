# homebrew-playpen

The Homebrew tap for [playpen](https://github.com/jaimebuildsthings/playpen):
`pen` runs a coding agent in a locked-down container on a git repo.

## Install

```sh
brew install jaimebuildsthings/playpen/pen
```

or, the same in two steps:

```sh
brew tap jaimebuildsthings/playpen
brew install pen
```

`pen` is built from source, so Homebrew fetches Rust for the build. To build
the latest `main` instead of the latest release:

```sh
brew install --HEAD jaimebuildsthings/playpen/pen
brew upgrade --fetch-HEAD pen   # later, to update it
```

`pen` needs Podman, which the formula leaves to you so that Podman Desktop
works too: `brew install podman` if you have neither. See playpen's README for
setting up its Podman machine.

## Updating the formula after a release

1. In playpen, set `version` in `Cargo.toml`, then tag and push the release:

   ```sh
   git tag -s v0.2.0 -m v0.2.0
   git push origin v0.2.0
   ```

2. Get the checksum of GitHub's tarball for the tag:

   ```sh
   curl -sL https://github.com/jaimebuildsthings/playpen/archive/refs/tags/v0.2.0.tar.gz | shasum -a 256
   ```

3. In `Formula/pen.rb`, change the tag in `url` and put the checksum in
   `sha256`. Check it, then commit and push:

   ```sh
   brew install --build-from-source jaimebuildsthings/playpen/pen
   brew test pen
   brew audit --strict --online jaimebuildsthings/playpen/pen
   ```

`brew bump-formula-pr --url <tarball url> jaimebuildsthings/playpen/pen` does
step 3 for you as a pull request.
