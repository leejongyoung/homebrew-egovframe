# Contributing

[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/flat.svg)](/docs/contributing/CONTRIBUTING.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](/docs/contributing/CONTRIBUTING.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](/docs/contributing/CONTRIBUTING.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](/docs/contributing/CONTRIBUTING.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](/docs/contributing/CONTRIBUTING.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](/docs/contributing/CONTRIBUTING.fr.md)

## Before you open a pull request

Edit the localized sources in `docs/`, not the generated files. `docs/config.yml` selects the default language. From the repository root, regenerate the four entrypoints and run the checks with Python 3.10 or later:

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install PyYAML==6.0.3
python3 scripts/sync_readme.py
python3 -m unittest discover -s tests -v
```

## Security

Do not report vulnerabilities in issues; follow the process in [SECURITY.en.md](/docs/security/SECURITY.en.md).
