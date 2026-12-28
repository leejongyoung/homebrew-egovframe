# homebrew-egovframe

[![Marco Estándar de Gobierno Electrónico](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat-es.svg)](https://www.egovframe.go.kr/)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](../LICENSE)
[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/flat.svg)](README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](README.fr.md)

Instala el IDE de eGovFrame para macOS con el [cask de Homebrew](https://formulae.brew.sh/cask/egovframedev). Los casks de este repositorio se han archivado. El cask central no requiere `brew tap` ni `brew trust`.

## Si usaste el tap anterior

Consulta los casks instalados con `brew list --cask --versions`. `egovframedev-latest` y los nombres que empiezan por `egovframedev@` son casks distintos. Actualizar `egovframedev` no los migra al cask central. Si necesitas una versión concreta, busca el archivo DMG de macOS para tu procesador en la [página oficial de descargas](https://www.egovframe.go.kr/home/sub.do?menuNo=107).

## Instalación

Con [Homebrew](https://brew.sh/), comprueba la versión disponible e instala el cask central:

```bash
brew info --cask egovframedev
brew install --cask egovframedev
```

Si ya tienes instalado el cask central, actualízalo en su lugar:

```bash
brew upgrade --cask egovframedev
```

- [Sitio web oficial de eGovFrame](https://www.egovframe.go.kr/)
- [Guía de firma de código](code-signing-guideline/code-signing-guideline.es.md)
- [Contribuciones](contributing/CONTRIBUTING.es.md)
- [Seguridad](security/SECURITY.es.md)

## Licencia

Consulte [LICENSE](../LICENSE). Los nombres y logotipos de eGovFrame pertenecen a sus respectivos titulares.
