# دليل المساهمة

[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](CONTRIBUTING.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](CONTRIBUTING.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](CONTRIBUTING.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](CONTRIBUTING.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/flat.svg)](CONTRIBUTING.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](CONTRIBUTING.fr.md)

## قبل فتح طلب سحب

عدّل الملفات الأصلية لكل لغة في `docs/` بدلًا من الملفات المُولّدة. يحدّد `docs/config.yml` اللغة الافتراضية. من جذر المستودع، أعد توليد المستندات الأربعة وشغّل الاختبارات باستخدام Python 3.10 أو أحدث:

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install PyYAML==6.0.3
python3 scripts/sync_readme.py
python3 -m unittest discover -s tests -v
```

## الأمان

لا تبلّغ عن الثغرات الأمنية في issues؛ اتبع الإجراء الموضح في [SECURITY.ar.md](../security/SECURITY.ar.md).
