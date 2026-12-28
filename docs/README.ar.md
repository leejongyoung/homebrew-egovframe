# homebrew-egovframe

[![الإطار القياسي للحكومة الإلكترونية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat-ar.svg)](https://www.egovframe.go.kr/)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](../LICENSE)
[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/flat.svg)](README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](README.fr.md)

ثبّت بيئة تطوير eGovFrame على macOS باستخدام [حزمة Homebrew المركزية](https://formulae.brew.sh/cask/egovframedev). أُرشفت حزم هذا المستودع. لا تحتاج إلى تشغيل `brew tap` أو `brew trust` لتثبيت الحزمة المركزية.

## إذا سبق أن ثبّتّ البرنامج من المستودع القديم

استخدم `brew list --cask --versions` لمعرفة الحزم المثبّتة. تُعدّ `egovframedev-latest` والحزم التي تبدأ أسماؤها بـ `egovframedev@` حزمًا مستقلة. لا تؤدي ترقية `egovframedev` إلى تحويلها تلقائيًا إلى الحزمة المركزية. إذا كنت بحاجة إلى إصدار محدّد، فابحث في [صفحة التنزيل الرسمية](https://www.egovframe.go.kr/home/sub.do?menuNo=107) عن ملف DMG لنظام macOS يناسب معالج جهازك.

## التثبيت

استخدم [Homebrew](https://brew.sh/) للتحقّق من الإصدار المتاح وتثبيت الحزمة المركزية:

```bash
brew info --cask egovframedev
brew install --cask egovframedev
```

إذا كانت الحزمة المركزية مثبّتة بالفعل، فقم بترقيتها بدلًا من إعادة تثبيتها:

```bash
brew upgrade --cask egovframedev
```

- [الموقع الرسمي لـ eGovFrame](https://www.egovframe.go.kr/)
- [دليل توقيع الشيفرة](code-signing-guideline/code-signing-guideline.ar.md)
- [المساهمة](contributing/CONTRIBUTING.ar.md)
- [الأمان](security/SECURITY.ar.md)

## الترخيص

راجع [LICENSE](../LICENSE). تعود حقوق أسماء وشعارات eGovFrame إلى أصحابها المعنيين.
