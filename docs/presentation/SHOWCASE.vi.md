<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Licensing"></p>

# Showcase: SDK HiTechCloud Licensing

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Kiểm tra, kích hoạt và quản lý bản quyền cho module và phần mềm của bạn.

Tải về: [PowerPoint](hitechcloud-licensing-sdk-vi.pptx) · [PDF](hitechcloud-licensing-sdk-vi.pdf)

## Bản quyền không còn quản lý qua email

| Trước đây | Với dự án này |
| --- | --- |
| Khoá bản quyền được cấp từ bảng tính | createLicense trả về khoá gắn với sản phẩm |
| Khách biết có bản mới sau vài tuần | checkUpdates báo cho module đang cài biết có gì mới |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Cho tác giả và cho đối tác

<img src="images/features-vi.png" alt="Kiểm tra và kích hoạt; Khoá lưu tại máy; Cập nhật và tải về; Endpoint đối tác; 11 client sinh tự động; Tự ký yêu cầu">

## Vòng đời một license

<img src="images/flow-vi.png" alt="Đối tác tạo → Module kích hoạt → Kiểm tra định kỳ → Gia hạn, tạm ngưng">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 20 endpoint |
| Nhóm endpoint: 6 | license, updates, products, partner, contract và các nhóm khác |
| hitechcloud-licensing-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Đối tác: nhận khoá và secret từ HiTechCloud; endpoint mở không cần khoá
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/licensing-sdk
cargo add hitechcloud-licensing

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-licensing-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_LICENSING_KEY=...
export HITECHCLOUD_LICENSING_SECRET=...
```

## Giới hạn và trách nhiệm

- **Thu hồi là không hoàn tác.** Dùng tạm ngưng nếu có thể cần khôi phục license
- **Giới hạn tần suất.** 120 yêu cầu mỗi 60 giây: hãy lưu tạm kết quả, đừng kiểm tra ở mỗi lượt xem trang
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-licensing-sdk-vi.pdf)
