# 기여 안내

[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](CONTRIBUTING.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/flat.svg)](CONTRIBUTING.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](CONTRIBUTING.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](CONTRIBUTING.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](CONTRIBUTING.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](CONTRIBUTING.fr.md)

## 풀 리퀘스트를 열기 전에

생성된 파일 대신 `docs/`의 언어별 원본을 수정하세요. 기본 언어는 `docs/config.yml`에서 지정합니다. 저장소 루트에서 Python 3.10 이상으로 문서 4개를 다시 생성하고 검증하세요.

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install PyYAML==6.0.3
python3 scripts/sync_readme.py
python3 -m unittest discover -s tests -v
```

## 보안

취약점은 이슈로 신고하지 말고 [SECURITY.ko.md](../security/SECURITY.ko.md) 의 절차를 따라 알려 주세요.
