# homebrew-egovframe

[![Cadre standard de l'administration électronique](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat-fr.svg)](https://www.egovframe.go.kr/)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](../LICENSE)
[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/flat.svg)](README.fr.md)

Installez l’IDE eGovFrame pour macOS avec le [cask Homebrew](https://formulae.brew.sh/cask/egovframedev). Les casks de ce dépôt ont été archivés. Le cask central ne nécessite ni `brew tap` ni `brew trust`.

## Si vous avez utilisé l’ancien tap

Vérifiez les casks installés avec `brew list --cask --versions`. `egovframedev-latest` et les noms commençant par `egovframedev@` désignent des casks distincts. La mise à jour d’`egovframedev` ne les convertit pas en cask central. Pour une version précise, recherchez une image DMG macOS adaptée à votre processeur sur la [page officielle de téléchargement](https://www.egovframe.go.kr/home/sub.do?menuNo=107).

## Installation

Avec [Homebrew](https://brew.sh/), vérifiez la version disponible puis installez le cask central :

```bash
brew info --cask egovframedev
brew install --cask egovframedev
```

Si le cask central est déjà installé, mettez-le plutôt à jour :

```bash
brew upgrade --cask egovframedev
```

- [Site officiel d'eGovFrame](https://www.egovframe.go.kr/)
- [Guide de signature de code](code-signing-guideline/code-signing-guideline.fr.md)
- [Contribuer](contributing/CONTRIBUTING.fr.md)
- [Sécurité](security/SECURITY.fr.md)

## Licence

Voir [LICENSE](../LICENSE). Les noms et logos d'eGovFrame appartiennent à leurs détenteurs respectifs.
