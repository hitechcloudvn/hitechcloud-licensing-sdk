<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Licensing: Kiểm tra, kích hoạt và quản lý bản quyền cho module và phần mềm của bạn"></p>

# SDK HiTechCloud Licensing

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud Licensing (ELMS). Tác giả phần mềm dùng nhóm endpoint mở để kiểm tra, kích hoạt và xem bản cập nhật; đối tác dùng nhóm endpoint có ký để tạo và quản lý license. Endpoint mở không cần khoá, endpoint đối tác cần khoá kèm secret ký.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-licensing-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-licensing-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Cho tác giả và cho đối tác: Kiểm tra và kích hoạt; Khoá lưu tại máy; Cập nhật và tải về; Endpoint đối tác; 11 client sinh tự động; Tự ký yêu cầu"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Đối tác tạo → Module kích hoạt → Kiểm tra định kỳ → Gia hạn, tạm ngưng"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://licensing.hitechcloud.vn/api` |
| Xác thực | Chữ ký HMAC-SHA256 trên từng yêu cầu (`X-Api-Key`, `X-Timestamp`, `X-Signature`) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://licensing.hitechcloud.vn/khach-hang> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep> |
| Sản phẩm | [/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep](https://hitechcloud.vn/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep) |
| Package Laravel | [hitechcloudvn/hitechcloud-licensing-laravel](https://github.com/hitechcloudvn/hitechcloud-licensing-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/releases/download/v0.2.1/hitechcloud-licensing-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-licensing @ git+https://github.com/hitechcloudvn/hitechcloud-licensing-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-licensing-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/licensing-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/licensing-sdk)) |
| Java 17+ | tải `hitechcloud-licensing-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-licensing:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Licensing.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.Licensing` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-licensing", git: "https://github.com/hitechcloudvn/hitechcloud-licensing-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-licensing` ([crates.io](https://crates.io/crates/hitechcloud-licensing)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-licensing-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-licensing-sdk.git", from: "0.2.1")`, product `HiTechCloudLicensing` |
| Dart 3.3+ / Flutter | `hitechcloud_licensing: {git: {url: https://github.com/hitechcloudvn/hitechcloud-licensing-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_licensing` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Licensing } from "hitechcloud-licensing";

const client = new Licensing({ apiKey: process.env.HITECHCLOUD_LICENSING_KEY, apiSecret: process.env.HITECHCLOUD_LICENSING_SECRET });
const result = await client.products.listProducts();
```

**Python**

```python
from hitechcloud_licensing import Licensing

client = Licensing()  # đọc HITECHCLOUD_LICENSING_* từ biến môi trường
result = client.products.list_products()
```

**Go**

```go
client, err := licensing.NewClient(licensing.Options{}) // đọc HITECHCLOUD_LICENSING_*
result, err := client.Products.ListProducts(ctx)
```

**Kotlin**

```kotlin
val client = Licensing() // đọc HITECHCLOUD_LICENSING_*
val result = client.products.listProducts() // suspend
```

**Swift**

```swift
let client = try Licensing() // đọc HITECHCLOUD_LICENSING_*
let result = try await client.products.listProducts()
```

**Dart / Flutter**

```dart
final client = Licensing(); // đọc HITECHCLOUD_LICENSING_*
final result = await client.products.listProducts();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_LICENSING_URL` | URL gốc (mặc định `https://licensing.hitechcloud.vn/api`) |
| `HITECHCLOUD_LICENSING_KEY` | Khoá API: do HiTechCloud cấp, secret được giao riêng |
| `HITECHCLOUD_LICENSING_SECRET` | Secret dùng để ký yêu cầu (không bao giờ gửi đi) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

**Ký yêu cầu.** Mỗi lần gửi (kể cả thử lại) dùng timestamp mới; chữ ký là HMAC-SHA256 dạng hex chữ thường, khoá bằng secret, trên chuỗi `TIMESTAMP.KEY.BODY_SHA256`, BODY_SHA256 là SHA-256 hex của đúng các byte thân yêu cầu. Máy chủ cho lệch giờ ±5 phút.

> Endpoint mở (verify, activate, deactivate, khoá cục bộ, public verify, kiểm tra cập nhật, sản phẩm, thông tin phiên bản) không cần khoá; nếu vẫn gửi chữ ký hợp lệ thì phản hồi cũng được ký. Endpoint đối tác cần đủ ba header. Lệch giờ cho phép 300 giây và mỗi chữ ký chỉ được nhận một lần (`401 Replayed request`). Khoá còn có thể bị giới hạn theo IP, endpoint và sản phẩm (`403`). Hãy ký đúng các byte thân bạn gửi.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `license` | POST | `/license/verify` | Kiểm tra bản quyền (không ghi kích hoạt); trả dữ liệu license và local key. (công khai) |
| `license` | POST | `/license/activate` | Đăng ký kích hoạt cho tên miền (theo activation_limit). (công khai) |
| `license` | POST | `/license/deactivate` | Gỡ kích hoạt theo tên miền. (công khai) |
| `license` | POST | `/license/verify_local` | Kiểm tra local key đã cấp. (công khai) |
| `license` | POST | `/license/public_verify` | Tra cứu công khai trạng thái bản quyền (có thể bị tắt → 403). (công khai) |
| `updates` | POST | `/updates/check` | Phiên bản mới nhất của sản phẩm; nếu gửi license_key thì phải đang hoạt động. (công khai) |
| `products` | GET | `/products` | Sản phẩm đang bán. Cũng nhận POST. (công khai) |
| `products` | GET | `/products/{product_key}/version.json` | version.json của phiên bản mới nhất (JSON thường, không bọc envelope). (công khai) |
| `partner` | POST | `/license/create` | [Đối tác, ký] Tạo license. Khoá gắn sản phẩm thì product_* bị ép theo sản phẩm đó. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `partner` | POST | `/license/renew` | [Đối tác, ký] Gia hạn license. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `partner` | POST | `/license/reset` | [Đối tác, ký] Đặt lại kích hoạt của license. |
| `partner` | POST | `/license/reissue` | [Đối tác, ký] Cấp lại license. |
| `partner` | POST | `/license/revoke` | [Đối tác, ký] Thu hồi license (xoá hẳn: không hoàn tác). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `partner` | POST | `/license/suspend` | [Đối tác, ký] Tạm ngưng license. |
| `partner` | POST | `/license/unsuspend` | [Đối tác, ký] Mở lại license. |
| `partner` | POST | `/license/terminate` | [Đối tác, ký] Chấm dứt license. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `contract` | POST | `/contract/create` | [Đối tác, ký] Sinh license từ contract key. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `contract` | POST | `/contract/destroy` | [Đối tác, ký] Xoá license thuộc contract (nếu contract cho phép). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `contract` | POST | `/contract/info` | [Đối tác, ký] Hạn mức và quyền của contract. |
| `downloads` | POST | `/downloads/get` | [Đối tác, ký] Lấy bản tải của phiên bản (cần license nếu phiên bản yêu cầu). |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"status":false,"message":"<text>","data":[]}  (success: {"status":true,"message":"…","data":{…}}; HTTP 200/4xx/422/429/503)`.

## Giới hạn

Theo IP thật: 120 yêu cầu / 60 giây (429 'Rate limit exceeded'); 30 lượt lỗi 4xx trong 600 giây thì IP bị lùi (429 'Too many failed attempts.'). Vượt độ dài trường → 422 'Field value too long'.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
