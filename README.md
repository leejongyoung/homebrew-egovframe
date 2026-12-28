# homebrew-egovframe

[![eGovFrame](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat.svg)](https://www.egovframe.go.kr/)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](LICENSE)
[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/flat.svg)](docs/README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](docs/README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](docs/README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](docs/README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](docs/README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](docs/README.fr.md)

Install the eGovFrame IDE on macOS with the [Homebrew Cask](https://formulae.brew.sh/cask/egovframedev). This repository’s casks have been archived. The central cask requires neither `brew tap` nor `brew trust`.

## Already installed from the old tap?

Use `brew list --cask --versions` to check what is installed. `egovframedev-latest` and names starting with `egovframedev@` are separate casks. Upgrading `egovframedev` does not migrate them. For a specific version, look for a macOS DMG for your processor on the [official download page](https://www.egovframe.go.kr/home/sub.do?menuNo=107).

## Installation

With [Homebrew](https://brew.sh/) installed, check the available version and install the central cask:

```bash
brew info --cask egovframedev
brew install --cask egovframedev
```

If you already have the central cask, upgrade it instead:

```bash
brew upgrade --cask egovframedev
```

- [eGovFrame website](https://www.egovframe.go.kr/)
- [Code signing guide](docs/code-signing-guideline/code-signing-guideline.en.md)
- [Contributing](docs/contributing/CONTRIBUTING.en.md)
- [Security](docs/security/SECURITY.en.md)

## License

See [LICENSE](LICENSE). eGovFrame names and logos belong to their respective owners.
