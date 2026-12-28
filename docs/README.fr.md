# homebrew-egovframe

<!-- latest-badge:start -->
[![Cadre standard de l'administration électronique](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat-fr.svg)](https://www.egovframe.go.kr/)
[![CI](https://github.com/leejongyoung/homebrew-egovframe/actions/workflows/ci.yml/badge.svg)](https://github.com/leejongyoung/homebrew-egovframe/actions/workflows/ci.yml)
[![Update casks](https://github.com/leejongyoung/homebrew-egovframe/actions/workflows/update-casks.yml/badge.svg)](https://github.com/leejongyoung/homebrew-egovframe/actions/workflows/update-casks.yml)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](../LICENSE)
<!-- latest-badge:end -->

[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/flat.svg)](README.fr.md)

<!-- work-only:start -->
> Documentation de maintenance : [Maintenance](../.github/MAINTENANCE.md).
<!-- work-only:end -->

## À propos

Casks Homebrew pour l'environnement de développement intégré (IDE) eGovFrame sur macOS. Les archives sont téléchargées directement depuis le serveur officiel d'eGovFrame.

- [Site officiel d'eGovFrame](https://www.egovframe.go.kr/)
- [Téléchargements de l'environnement de développement](https://www.egovframe.go.kr/home/sub.do?menuNo=40)
- [Guide de signature de code](code-signing-guideline/code-signing-guideline.fr.md)

## Installation

Avec [Homebrew](https://brew.sh/), utilisez l’une des commandes ci-dessous avec le nom complet. Inutile d’exécuter `brew tap` ou `brew trust` séparément : [seul le cask choisi est approuvé](https://docs.brew.sh/Tap-Trust), pas le tap entier.

### Installer la dernière version

```bash
brew install --cask leejongyoung/egovframe/egovframedev-latest
```

Le cask de la dernière version dans ce tap se nomme `egovframedev-latest`. Utilisez explicitement ce nom lors de l'installation.

### Installer une version spécifique

Choisissez l'un des casks disponibles :

```bash
brew install --cask leejongyoung/egovframe/egovframedev@5.0.3
brew install --cask leejongyoung/egovframe/egovframedev@4.3.1
brew install --cask leejongyoung/egovframe/egovframedev@4.2.1
brew install --cask leejongyoung/egovframe/egovframedev@4.1.1
brew install --cask leejongyoung/egovframe/egovframedev@4.0.0
brew install --cask leejongyoung/egovframe/egovframedev@3.10.0
```

### Mettre à jour le dernier cask

```bash
brew update
brew upgrade --cask leejongyoung/egovframe/egovframedev-latest
```

## Architectures prises en charge et chemin de l'application

- Tous les casks listés à l'exception des versions 3.10.0 et 4.0.0 fournissent des binaires pour Apple Silicon (ARM64) et Intel (x86_64) ; Homebrew sélectionne automatiquement l'architecture correspondante.
- Les versions 3.10.0 et 4.0.0 fournissent uniquement des binaires Intel (x86_64).
- Les applications sont installées dans `/Applications/` :
  - 3.10.0 et 4.0.0 : `eGovFrameDev-X.X.X-Mac-64bit.app`
  - Casks bi-architecture utilisant la nomenclature `Mac` : `eGovFrameDev-X.X.X-Mac-AArch64.app` ou `eGovFrameDev-X.X.X-Mac-x86_64.app`
  - Casks bi-architecture utilisant la nomenclature `macOS` : `eGovFrameDev-X.X.X-macOS-AArch64.app` ou `eGovFrameDev-X.X.X-macOS-x86_64.app`

## Licence

Voir [LICENSE](../LICENSE). Les noms et logos d'eGovFrame appartiennent à leurs détenteurs respectifs.
