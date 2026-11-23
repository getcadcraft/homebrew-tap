# CadCraft Homebrew tap

Homebrew tap for [CadCraft Studio](https://getcadcraft.com/studio) on macOS.

```sh
brew tap getcadcraft/tap
brew install --cask cadcraft-studio
```

If Homebrew refuses the cask because the tap is untrusted (Homebrew 7 asks for this once), run `brew trust getcadcraft/tap` and try again.

The cask installs the same disk image as the [download page](https://getcadcraft.com/download?os=macos) and pins its version and SHA-256. Studio updates itself, so the cask is marked `auto_updates`.

**Signed and notarized.** From version 0.10.0 the app is signed with CadCraft's Apple Developer ID and notarized by Apple, so macOS opens it normally (the first time it asks whether to open an app downloaded from the internet). Versions up to 0.9.0 were signed ad hoc only.

Issues with the app itself: <https://getcadcraft.com/suggest>.
