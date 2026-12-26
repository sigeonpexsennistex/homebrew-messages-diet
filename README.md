# homebrew-messages-diet

A Homebrew tap for [Messages Diet](https://sigeonpexsennistex.github.io/messages-diet/).

```sh
brew tap sigeonpexsennistex/messages-diet && brew trust --cask sigeonpexsennistex/messages-diet/messages-diet && brew install --cask messages-diet
```

Homebrew 7 requires `brew trust` for a non-official tap. This one command installs the app, clears the quarantine flag Homebrew adds, and opens it with Gatekeeper on and no prompt. It still needs Full Disk Access:

System Settings → Privacy & Security → Full Disk Access → turn on Messages Diet.

The direct DMG/ZIP downloads are on the [download section](https://sigeonpexsennistex.github.io/messages-diet/#download). Those need one "Open Anyway" in Privacy & Security when Gatekeeper is on.
