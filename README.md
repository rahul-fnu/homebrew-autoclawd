# homebrew-autoclawd

Homebrew tap for [autoclawd](https://github.com/rahul-fnu/autoclawd) — Linear tickets → Claude Code in Docker → PRs.

## Install

```bash
brew install rahul-fnu/autoclawd/autoclawd
```

This installs autoclawd and Docker Desktop (if not already installed).

## Setup

```bash
autoclawd init        # interactive setup (Linear key, GitHub token)
autoclawd watch       # start polling Linear for tickets
```

## Update

```bash
brew upgrade autoclawd
```
