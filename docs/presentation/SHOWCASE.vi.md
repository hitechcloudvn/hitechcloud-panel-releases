<p align="center"><img src="images/banner-vi.png" alt="Bản phát hành HiTechCloud Panel"></p>

# Showcase: Bản phát hành HiTechCloud Panel

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Tệp tải về có chữ ký và script cài đặt HiTechCloud Panel, không kèm mã nguồn.

Tải về: [PowerPoint](hitechcloud-panel-releases-vi.pptx) · [PDF](hitechcloud-panel-releases-vi.pdf)

## Vì sao chỉ có một nơi tải

| Trước đây | Với dự án này |
| --- | --- |
| Gói cài đặt bị chép qua nhiều website | Kho này là nguồn tải duy nhất |
| Không biết tệp đã bị sửa hay chưa | Mã kiểm tra được ký bằng khoá phát hành |
| Nhãn "Latest" có thể là thành phần khác | Phiên bản panel và CLI mới nhất có địa chỉ riêng |

## Phát hành những gì

<img src="images/features-vi.png" alt="Gói cài đặt; install.sh; Chữ ký; Tệp phiên bản">

## Hình ảnh thực tế

**Panel người dùng (dữ liệu demo)**

<img src="../../docs/presentation/images/shot-user-dashboard.png" alt="Panel người dùng (dữ liệu demo)">

**HiTechAdmin, cấu hình WebEngine (dữ liệu demo)**

<img src="../../docs/presentation/images/shot-admin-webservers.png" alt="HiTechAdmin, cấu hình WebEngine (dữ liệu demo)">

**HiTechAdmin, các gói hosting (dữ liệu demo)**

<img src="../../docs/presentation/images/shot-admin-plans.png" alt="HiTechAdmin, các gói hosting (dữ liệu demo)">

## Script cài đặt làm gì

<img src="images/flow-vi.png" alt="Tìm phiên bản → Tải về → Kiểm tra → Cài đặt">

## Có gì ở đây

| Thành phần | Nhiệm vụ |
| --- | --- |
| Trang Releases | Các gói, đặt tên theo thành phần và phiên bản, ví dụ panel-v4.3.2 |
| install.sh | Script phía sau get.panel.hitechcloud.vn |
| SHA256SUMS | Mã kiểm tra của mọi tệp trong bản phát hành |
| SHA256SUMS.asc, SHA256SUMS.sig | Chữ ký GPG và Ed25519 của tệp đó |

## Cài đặt

1. Chuẩn bị máy chủ Linux mới, được hỗ trợ, đăng nhập root
2. Chạy lệnh cài đặt
3. Đọc địa chỉ và thông tin đăng nhập in ra ở cuối

```bash
# install on a fresh, supported server, as root
bash <(curl -fsSL https://get.panel.hitechcloud.vn)

# newest versions, as plain text
curl https://get.panel.hitechcloud.vn/version
curl https://get.panel.hitechcloud.vn/cli-version

# check files you downloaded yourself
gpg --verify SHA256SUMS.asc SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
```

## Điều cần biết

- **Bản phát hành cũ.** Bản có từ trước khi ký số chỉ có SHA256SUMS
- **Kiểm tra không đạt.** Tệp không khớp sẽ không được chạy. Hãy tải lại, nếu vẫn lỗi thì báo cho chúng tôi
- **Giấy phép nhị phân.** Được dùng các gói theo Giấy phép nhị phân HiTechCloud Panel

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-panel-releases-vi.pdf)
