# Kalon apps for Homebrew

Four small programs for the Mac that belong together. Each works alone.

| | | Needs |
| --- | --- | --- |
| [Kalon](https://github.com/Kalon-apps/Kalon) | the status bar | macOS 15 |
| [Thyra](https://github.com/Kalon-apps/Thyra) | the launcher | macOS 13 |
| [Theke](https://github.com/Kalon-apps/Theke) | the file manager | macOS 14 |
| [Galene](https://github.com/Kalon-apps/Galene) | the window manager | macOS 26 |

All of them need a Mac with Apple Silicon.

## Install

All four:

```sh
brew install --cask kalon-apps/tap/kalon kalon-apps/tap/thyra kalon-apps/tap/theke kalon-apps/tap/galene
```

Or only the ones you want, for example `brew install --cask kalon-apps/tap/thyra`.

## The first time

The apps are not registered with Apple, so macOS stops each of them once. Open the app, then go to
System Settings, Privacy & Security, scroll down and click **Open Anyway**.

## Update and remove

```sh
brew upgrade --cask kalon thyra theke galene
brew uninstall --cask thyra
brew uninstall --cask --zap thyra     # also removes its settings
```
