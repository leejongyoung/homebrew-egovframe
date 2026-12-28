# homebrew-egovframe

[![Khung chuẩn Chính phủ điện tử](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/unversioned/flat-vi.svg)](https://www.egovframe.go.kr/)
[![Homebrew Cask](https://img.shields.io/homebrew/cask/v/egovframedev?label=Homebrew&logo=homebrew)](https://formulae.brew.sh/cask/egovframedev)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](../LICENSE)
[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](README.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](README.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](README.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/flat.svg)](README.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](README.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/outline.svg)](README.fr.md)

Cài đặt IDE eGovFrame trên macOS bằng [cask của Homebrew](https://formulae.brew.sh/cask/egovframedev). Các cask trong kho này đã được lưu trữ. Bạn không cần chạy `brew tap` hay `brew trust` để cài cask từ kho chính của Homebrew.

## Nếu đã cài từ tap cũ

Dùng `brew list --cask --versions` để xem các cask đã cài. `egovframedev-latest` và các tên bắt đầu bằng `egovframedev@` là những cask riêng biệt. Việc nâng cấp `egovframedev` không tự chuyển chúng sang cask của kho chính. Nếu cần một phiên bản cụ thể, hãy tìm tệp DMG cho macOS phù hợp với bộ xử lý của máy trên [trang tải xuống chính thức](https://www.egovframe.go.kr/home/sub.do?menuNo=107).

## Cài đặt

Dùng [Homebrew](https://brew.sh/) để kiểm tra phiên bản hiện có và cài cask từ kho chính:

```bash
brew info --cask egovframedev
brew install --cask egovframedev
```

Nếu đã cài cask từ kho chính, hãy nâng cấp thay vì cài lại:

```bash
brew upgrade --cask egovframedev
```

- [Trang chủ chính thức của eGovFrame](https://www.egovframe.go.kr/)
- [Hướng dẫn ký mã (code signing)](code-signing-guideline/code-signing-guideline.vi.md)
- [Đóng góp](contributing/CONTRIBUTING.vi.md)
- [Bảo mật](security/SECURITY.vi.md)

## Giấy phép

Xem [LICENSE](../LICENSE). Tên gọi và biểu trưng eGovFrame thuộc quyền sở hữu của các chủ sở hữu tương ứng.
