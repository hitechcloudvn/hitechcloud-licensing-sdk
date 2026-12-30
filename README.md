<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Licensing SDK: Verify, activate and manage software licences for your own modules and products"></p>

# HiTechCloud Licensing SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for HiTechCloud Licensing (ELMS). Software authors use the open endpoints to verify, activate and check for updates; partners use the signed endpoints to create and manage licences. Open endpoints need no key, partner endpoints need a key with a signing secret.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-licensing-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-licensing-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="For authors and for partners: Verify and activate; Local key; Updates and downloads; Partner endpoints; 11 generated clients; Requests are signed for you"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Partner creates it → Module activates → Regular checks → Renew or suspend"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://licensing.hitechcloud.vn/api` |
| Authentication | HMAC-SHA256 request signature (`X-Api-Key`, `X-Timestamp`, `X-Signature`) |
| Portal (keys, settings) | <https://licensing.hitechcloud.vn/khach-hang> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep> |
| Products | [/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep](https://hitechcloud.vn/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep) |
| Laravel package | [hitechcloudvn/hitechcloud-licensing-laravel](https://github.com/hitechcloudvn/hitechcloud-licensing-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-licensing-sdk/releases/download/v0.2.1/hitechcloud-licensing-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-licensing @ git+https://github.com/hitechcloudvn/hitechcloud-licensing-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-licensing-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/licensing-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/licensing-sdk)) |
| Java 17+ | download `hitechcloud-licensing-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-licensing:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Licensing.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Licensing` once published) |
| Ruby 3.1+ | `gem "hitechcloud-licensing", git: "https://github.com/hitechcloudvn/hitechcloud-licensing-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-licensing` ([crates.io](https://crates.io/crates/hitechcloud-licensing)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-licensing-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-licensing-sdk.git", from: "0.2.1")`, product `HiTechCloudLicensing` |
| Dart 3.3+ / Flutter | `hitechcloud_licensing: {git: {url: https://github.com/hitechcloudvn/hitechcloud-licensing-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_licensing` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Licensing } from "hitechcloud-licensing";

const client = new Licensing({ apiKey: process.env.HITECHCLOUD_LICENSING_KEY, apiSecret: process.env.HITECHCLOUD_LICENSING_SECRET });
const result = await client.products.listProducts();
```

**Python**

```python
from hitechcloud_licensing import Licensing

client = Licensing()  # reads HITECHCLOUD_LICENSING_* from the environment
result = client.products.list_products()
```

**Go**

```go
client, err := licensing.NewClient(licensing.Options{}) // reads HITECHCLOUD_LICENSING_*
result, err := client.Products.ListProducts(ctx)
```

**Kotlin**

```kotlin
val client = Licensing() // reads HITECHCLOUD_LICENSING_*
val result = client.products.listProducts() // suspend
```

**Swift**

```swift
let client = try Licensing() // reads HITECHCLOUD_LICENSING_*
let result = try await client.products.listProducts()
```

**Dart / Flutter**

```dart
final client = Licensing(); // reads HITECHCLOUD_LICENSING_*
final result = await client.products.listProducts();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_LICENSING_URL` | Base URL (default `https://licensing.hitechcloud.vn/api`) |
| `HITECHCLOUD_LICENSING_KEY` | API key: issued by HiTechCloud, the secret is delivered separately |
| `HITECHCLOUD_LICENSING_SECRET` | API secret used to sign requests (never sent over the wire) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

**Request signing.** Each attempt sends a fresh timestamp; the signature is lower-case hex HMAC-SHA256, keyed with your secret, of `TIMESTAMP.KEY.BODY_SHA256` and BODY_SHA256 is the hex SHA-256 of the exact body bytes. The server allows ±5 minutes of clock skew.

> Open endpoints (verify, activate, deactivate, local key, public verify, update check, products, version data) need no key; if you send a valid signature anyway, the response is signed as well. Partner endpoints need all three headers. The allowed clock skew is 300 s and each signature is accepted once (`401 Replayed request`). A key can also be limited by IP address, by endpoint and by product (`403`). Sign the exact body bytes that you send.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `license` | POST | `/license/verify` | Verify a license (no activation recorded); returns license data and a signed local key. (public) |
| `license` | POST | `/license/activate` | Register an activation for a domain (respects activation_limit). (public) |
| `license` | POST | `/license/deactivate` | Remove the activation of a domain. (public) |
| `license` | POST | `/license/verify_local` | Check a previously issued local key offline-style. (public) |
| `license` | POST | `/license/public_verify` | Public lookup of a license status (can be disabled by the operator → 403). (public) |
| `updates` | POST | `/updates/check` | Latest published version of a product; license must be active/reissued if given. (public) |
| `products` | GET | `/products` | Active products (id, product_name, product_key, latest_version, download_url, update_notes, description). POST is also accepted. (public) |
| `products` | GET | `/products/{product_key}/version.json` | version.json of the latest published version (pretty JSON, not the {status,message,data} envelope). (public) |
| `partner` | POST | `/license/create` | [Partner, signed] Create a license. If the key is bound to a product, product_* is forced to it. **(real, billable or irreversible)** |
| `partner` | POST | `/license/renew` | [Partner, signed] Renew a license. **(real, billable or irreversible)** |
| `partner` | POST | `/license/reset` | [Partner, signed] Reset activations/bindings of a license. |
| `partner` | POST | `/license/reissue` | [Partner, signed] Reissue a license. |
| `partner` | POST | `/license/revoke` | [Partner, signed] Revoke a license (deletes the license row: irreversible). **(real, billable or irreversible)** |
| `partner` | POST | `/license/suspend` | [Partner, signed] Suspend a license. |
| `partner` | POST | `/license/unsuspend` | [Partner, signed] Reactivate a suspended license. |
| `partner` | POST | `/license/terminate` | [Partner, signed] Terminate a license. **(real, billable or irreversible)** |
| `contract` | POST | `/contract/create` | [Partner, signed] Generate a license from a contract key. **(real, billable or irreversible)** |
| `contract` | POST | `/contract/destroy` | [Partner, signed] Delete a license generated under a contract (if the contract allows). **(real, billable or irreversible)** |
| `contract` | POST | `/contract/info` | [Partner, signed] Contract quota and permissions. |
| `downloads` | POST | `/downloads/get` | [Partner, signed] Get a download for a product version (license required if the version demands it). |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"status":false,"message":"<text>","data":[]}  (success: {"status":true,"message":"…","data":{…}}; HTTP 200/4xx/422/429/503)`.

## Limits

Per real client IP: 120 requests / 60 s (429 'Rate limit exceeded'); after 30 failed (4xx) calls within 600 s the IP is backed off (429 'Too many failed attempts.'). Field length limits enforced (422 'Field value too long').

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
