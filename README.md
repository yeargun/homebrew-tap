# Eddocu's Homebrew tap

[![Homebrew tap](https://img.shields.io/badge/homebrew-yeargun%2Ftap%2Feddocu-orange?logo=homebrew)](https://github.com/yeargun/homebrew-tap)
[![Latest release](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Feddocu.com%2Fdownload%2Fmac%2Fupdates.json&query=%24.releases%5B0%5D.version&label=release)](https://eddocu.com/download)

[Eddocu](https://eddocu.com) edits PDF, Word (DOCX) and PowerPoint (PPTX) documents, and works offline. This tap
holds the cask that installs the official release from eddocu.com (it contains no Eddocu app source code) and
formulas for our open-source command-line tools.

```sh
brew install --cask yeargun/tap/eddocu
```

(`brew tap yeargun/tap` first is optional; Homebrew may ask you to `brew trust yeargun/tap` once, as it does for any
tap outside its own.)

- **macOS** (Ventura or later, Apple silicon and Intel): the notarized universal app, into `/Applications`.
  It updates itself, so `brew upgrade` leaves it alone; `brew upgrade --greedy` reinstalls the newest.
- **Linux** (x86_64): the AppImage, into `~/Applications`, with a menu entry for PDF, Word and PowerPoint files.
  `brew upgrade` brings new releases.

## Command-line tools

Eddocu's open-source (MIT) document CLIs, built from their tagged GitHub releases; each needs Node, which Homebrew
installs with it:

```sh
brew install yeargun/tap/pdf-redact-check       # text still extractable under black boxes in PDFs
brew install yeargun/tap/pdf-font-audit         # fonts, colour, page sizes and PDF/A claims before you submit
brew install yeargun/tap/office-metadata-scrub  # hidden metadata in Word, PowerPoint, Excel and PDF files
```

Sources: [pdf-redact-check](https://github.com/eddocu/pdf-redact-check),
[pdf-font-audit](https://github.com/eddocu/pdf-font-audit),
[office-metadata-scrub](https://github.com/eddocu/office-metadata-scrub).

## Works offline

Opening, editing and saving documents happen on your Mac and need no account and no connection. To see it for
yourself: install, turn Wi-Fi off, open a PDF or DOCX, edit it and save. AI features and Cloud Sync are optional and
are the only parts that go online; Eddocu asks before it sends anything to an AI service.

## Uninstall

```sh
brew uninstall --cask eddocu          # the app
brew uninstall --cask --zap eddocu    # the app and its settings and caches (your documents stay)
```

## License

Eddocu is proprietary software, free for personal use: <https://eddocu.com/terms>. The cask and formulas in this
repository are available under the MIT license; see [LICENSE](LICENSE).

Problems with the cask or a formula: open an issue here. Problems with the app: support@eddocu.com.
