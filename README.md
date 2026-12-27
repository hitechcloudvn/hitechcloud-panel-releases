# HiTechCloud Panel — Releases

[Tiếng Việt bên dưới](#tiếng-việt)

This repository publishes **built packages only** for HiTechCloud Panel and its components (panel, HiTechAdmin, HiTechCloud CLI, mail, AI, devkit and the other add-ons). It contains no source code.

HiTechCloud Panel is a hosting control panel for Linux servers by HiTechCloud (PHO TUE SOFTWARE SOLUTIONS JSC). Website and documentation: **https://panel.hitechcloud.vn**. Licences for commercial and Enterprise use: **https://licensing.hitechcloud.vn**. Support: **https://support.hitechcloud.vn**.

## Releases

Every component has its own release, named `<component>-v<version>`, for example `panel-v4.3.1`, `cli-v4.3.1`, `admin-v1.2.0`. See the [Releases](../../releases) page.

## Install

Follow the installation guide at https://panel.hitechcloud.vn/docs/ . Download only from this repository's releases or from the URLs in the documentation, and verify what you downloaded (below) before installing.

## Verify downloads

Each release carries `SHA256SUMS` and `SHA256SUMS.asc`, a detached GPG signature by the key **HiTechCloud Release Signing**:

```
Fingerprint: 9A8B 5A33 8EF9 F1E5 8AD2  5368 B005 666B C054 D302
```

```sh
gpg --recv-keys 9A8B5A338EF9F1E58AD25368B005666BC054D302   # or import the key published at panel.hitechcloud.vn
gpg --verify SHA256SUMS.asc SHA256SUMS                     # must be a good signature from the fingerprint above
sha256sum -c --ignore-missing SHA256SUMS                   # every downloaded file must report OK
```

Releases published before signing was introduced have `SHA256SUMS` only.

## Licence

The packages are licensed under the [HiTechCloud Panel Binary License](LICENSE). Third-party components inside the packages keep their own licences.

---

## Tiếng Việt

Kho này chỉ phát hành **bản build** của HiTechCloud Panel và các thành phần (panel, HiTechAdmin, HiTechCloud CLI, mail, AI, devkit và các tiện ích khác), **không chứa mã nguồn**.

Trang chủ và tài liệu: **https://panel.hitechcloud.vn**. Giấy phép thương mại và Enterprise: **https://licensing.hitechcloud.vn**. Hỗ trợ: **https://support.hitechcloud.vn**.

Mỗi thành phần có bản phát hành riêng tên `<thành-phần>-v<phiên-bản>` (ví dụ `panel-v4.3.1`). Cài đặt theo hướng dẫn tại https://panel.hitechcloud.vn/docs/ .

**Kiểm tra tệp tải về:** mỗi bản phát hành có `SHA256SUMS` và `SHA256SUMS.asc` ký bằng khoá **HiTechCloud Release Signing**, dấu vân tay `9A8B 5A33 8EF9 F1E5 8AD2  5368 B005 666B C054 D302`. Chạy `gpg --verify SHA256SUMS.asc SHA256SUMS` (phải hợp lệ, đúng dấu vân tay) rồi `sha256sum -c --ignore-missing SHA256SUMS` (mọi tệp báo OK). Bản phát hành trước khi có ký số chỉ có `SHA256SUMS`.

Bản build dùng theo [Giấy phép nhị phân HiTechCloud Panel](LICENSE).
