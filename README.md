# Eddocu's Homebrew tap

[Eddocu](https://eddocu.com) edits PDF, Word and PowerPoint documents, offline included. This tap holds only the
cask that installs the official release from eddocu.com; it contains no Eddocu source code.

```sh
brew tap yeargun/tap
brew trust yeargun/tap    # Homebrew asks this once for any tap outside its own
brew install --cask yeargun/tap/eddocu
```

- **macOS** (Ventura or later): the notarized universal app, into `/Applications`. It updates itself.
- **Linux** (x86_64): the AppImage, into `~/Applications`, with a menu entry for PDF, Word and PowerPoint files.
  `brew upgrade` brings new releases.

## License

Eddocu is proprietary software: <https://eddocu.com/terms>. The cask in this repository (and nothing else) is
available under the MIT license; see [LICENSE](LICENSE).

Problems with the cask: open an issue here. Problems with the app: support@eddocu.com.
