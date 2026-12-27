# Hướng dẫn đóng góp

[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](CONTRIBUTING.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](CONTRIBUTING.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](CONTRIBUTING.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/flat.svg)](CONTRIBUTING.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](CONTRIBUTING.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](CONTRIBUTING.fr.md)

## Trước khi mở pull request

Hãy sửa bản gốc theo ngôn ngữ trong `docs/`, không sửa tệp được tạo tự động. `docs/config.yml` xác định ngôn ngữ mặc định. Tại thư mục gốc của kho, dùng Python 3.10 trở lên để tạo lại bốn tài liệu và chạy kiểm thử:

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install PyYAML==6.0.3
python3 scripts/sync_readme.py
python3 -m unittest discover -s tests -v
```

## Bảo mật

Không báo cáo lỗ hổng bảo mật qua issue; hãy làm theo quy trình trong [SECURITY.vi.md](../security/SECURITY.vi.md).
