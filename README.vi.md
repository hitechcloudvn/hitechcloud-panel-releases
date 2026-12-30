<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="Bản phát hành HiTechCloud Panel: Tệp tải về có chữ ký và script cài đặt HiTechCloud Panel, không kèm mã nguồn"></p>

# Bản phát hành HiTechCloud Panel

[English](README.md) · **Tiếng Việt**

Mọi lần cài đặt và cập nhật HiTechCloud Panel đều tải từ kho này. Kho phát hành các gói đã build của panel, HiTechAdmin, hitechcloudcli và các tiện ích, mỗi bản kèm mã kiểm tra và chữ ký. Script cài đặt kiểm tra cả hai trước khi chạy bất cứ thứ gì. Mã nguồn không được công bố ở đây.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-panel-releases-vi.pptx), [PDF](docs/presentation/hitechcloud-panel-releases-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Phát hành những gì: Gói cài đặt; install.sh; Chữ ký; Tệp phiên bản"></p>

<p align="center">
<img src="docs/presentation/images/shot-user-dashboard.png" width="32%" alt="Panel người dùng (dữ liệu demo)">
<img src="docs/presentation/images/shot-admin-webservers.png" width="32%" alt="HiTechAdmin, cấu hình WebEngine (dữ liệu demo)">
<img src="docs/presentation/images/shot-admin-plans.png" width="32%" alt="HiTechAdmin, các gói hosting (dữ liệu demo)">
</p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tìm phiên bản → Tải về → Kiểm tra → Cài đặt"></p>

## Cài đặt

Trên máy chủ Linux mới, được hỗ trợ, chạy bằng root:

```sh
bash <(curl -fsSL https://get.panel.hitechcloud.vn)
```

[`install.sh`](install.sh) tải `hitechcloudcli` đúng kiến trúc máy từ bản `cli-v*` mới nhất, hoặc từ phiên bản đặt bằng `HITECHCLOUD_VERSION` hay `--version`. Script kiểm tra chữ ký GPG `SHA256SUMS.asc`, nếu không có gpg thì kiểm tra chữ ký Ed25519 `SHA256SUMS.sig`, sau đó đối chiếu tệp với `SHA256SUMS`. Chỉ khi mọi thứ khớp mới chạy `hitechcloudcli server-install` với cùng tuỳ chọn. Hướng dẫn đầy đủ: <https://panel.hitechcloud.vn/docs/articles/install-update/install/>

## Cách đặt tên bản phát hành

Mỗi thành phần có bản phát hành riêng, `<thành phần>-v<phiên bản>`, ví dụ `panel-v4.3.2`, `cli-v4.3.2` hoặc `admin-v4.0.6`. Xem trang [Releases](https://github.com/hitechcloudvn/hitechcloud-panel-releases/releases).

Nhãn "Latest" của GitHub có thể trỏ tới thành phần bất kỳ. Phiên bản mới nhất của panel và CLI được công bố thành tệp chữ:

| Thành phần | Địa chỉ |
| --- | --- |
| Panel | <https://get.panel.hitechcloud.vn/version> |
| hitechcloudcli | <https://get.panel.hitechcloud.vn/cli-version> |

Hai tệp này ghi bản `panel-v*` và `cli-v*` mới nhất, không tính bản thử (pre-release).

## Kiểm tra tệp tải về

Khoá dùng để ký là **HiTechCloud Release Signing**:

```text
Dấu vân tay: 9A8B 5A33 8EF9 F1E5 8AD2  5368 B005 666B C054 D302
```

```sh
gpg --recv-keys 9A8B5A338EF9F1E58AD25368B005666BC054D302   # hoặc nhập khoá công bố tại panel.hitechcloud.vn
gpg --verify SHA256SUMS.asc SHA256SUMS                     # phải là chữ ký hợp lệ, đúng dấu vân tay trên
sha256sum -c --ignore-missing SHA256SUMS                   # mọi tệp đã tải phải báo OK
```

Bản phát hành có từ trước khi áp dụng ký số chỉ có `SHA256SUMS`.

## Liên kết

- Website và tài liệu: <https://panel.hitechcloud.vn>
- Giấy phép thương mại và Enterprise: <https://licensing.hitechcloud.vn>
- Hỗ trợ: <https://support.hitechcloud.vn>
- Demo: <https://demo.panel.hitechcloud.vn>

## Giấy phép

Các gói theo [Giấy phép nhị phân HiTechCloud Panel](LICENSE). Thành phần của bên thứ ba trong gói giữ giấy phép riêng.

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md)
