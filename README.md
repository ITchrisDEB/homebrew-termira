# homebrew-termira

Homebrew tap for [termira](https://github.com/ITchrisDEB/termira), a tiling terminal emulator written in Rust (macOS and Linux).

## Install

```sh
brew tap ITchrisDEB/termira
brew install ITchrisDEB/termira/termira                # command line binary, built from source
brew install --cask ITchrisDEB/termira/termira         # macOS only: Termira.app (Apple silicon and Intel)
```

The formula builds termira from its source archive: Homebrew installs Rust for the build, which takes a few minutes.
It installs the binary, the man pages, the bash, zsh and fish completions, the terminfo entry and, on Linux, the
`.desktop` launcher and the icons.

## macOS app: first launch

After each install or upgrade of the app, run once:

```sh
xattr -dr com.apple.quarantine /Applications/Termira.app
```

## Update and remove

```sh
brew update && brew upgrade termira
brew uninstall termira            # or: brew uninstall --cask termira
```

## Notes

- Linux: Homebrew uses its own glibc, so the formula also works where the release packages need a newer glibc.
- The formula builds curve25519-dalek with its portable backend: Homebrew compiles with `target-cpu=native`, and on
  CPUs with AVX-512 IFMA the default choice fails to compile.
