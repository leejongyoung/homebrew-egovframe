# homebrew-egovframe

[![전자정부표준프레임워크](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat-ko.svg)](https://www.egovframe.go.kr/)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](../LICENSE)
[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/flat.svg)](README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](README.fr.md)

macOS용 전자정부 표준프레임워크 개발환경(IDE)은 [Homebrew 중앙 Cask](https://formulae.brew.sh/cask/egovframedev)로 설치합니다. 이 저장소의 Cask는 아카이빙되었습니다. 중앙 Cask 설치에는 `brew tap`이나 `brew trust`가 필요하지 않습니다.

## 기존 tap에서 설치한 경우

`brew list --cask --versions`로 설치된 항목을 확인하세요. `egovframedev-latest`와 이름이 `egovframedev@`로 시작하는 항목은 별도 Cask입니다. `egovframedev`를 업그레이드해도 이들 항목이 중앙 Cask로 자동 전환되지는 않습니다. 특정 버전이 필요하다면 [공식 다운로드 페이지](https://www.egovframe.go.kr/home/sub.do?menuNo=107)에서 Mac의 프로세서에 맞는 DMG가 있는지 확인하세요.

## 설치 방법

[Homebrew](https://brew.sh/)에서 제공하는 버전을 확인한 뒤 중앙 Cask를 설치하세요.

```bash
brew info --cask egovframedev
brew install --cask egovframedev
```

중앙 Cask를 이미 설치했다면 설치 대신 다음 명령으로 업데이트하세요.

```bash
brew upgrade --cask egovframedev
```

- [표준프레임워크 포털](https://www.egovframe.go.kr/)
- [코드 서명 가이드](code-signing-guideline/code-signing-guideline.ko.md)
- [기여 안내](contributing/CONTRIBUTING.ko.md)
- [보안 정책](security/SECURITY.ko.md)

## 라이선스

[LICENSE](../LICENSE)를 참고하세요. eGovFrame 명칭과 로고의 권리는 각 권리자에게 있습니다.
