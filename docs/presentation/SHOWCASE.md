<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Licensing SDK"></p>

# HiTechCloud Licensing SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Verify, activate and manage software licences for your own modules and products.

Download: [PowerPoint](hitechcloud-licensing-sdk-en.pptx) · [PDF](hitechcloud-licensing-sdk-en.pdf)

## Licence checks that do not live in email

| Before | With this project |
| --- | --- |
| Licence keys are issued from a spreadsheet | createLicense returns a key bound to a product |
| Customers learn about updates weeks later | checkUpdates tells the installed module what is new |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## For authors and for partners

<img src="images/features-en.png" alt="Verify and activate; Local key; Updates and downloads; Partner endpoints; 11 generated clients; Requests are signed for you">

## Life of a licence

<img src="images/flow-en.png" alt="Partner creates it → Module activates → Regular checks → Renew or suspend">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 20 endpoints |
| Endpoint groups: 6 | license, updates, products, partner, contract and more |
| hitechcloud-licensing-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Partners: get a key and secret from HiTechCloud; open endpoints need none
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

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

## Limits and duties

- **Revoking cannot be undone.** Use suspend when you may want to bring the licence back
- **Rate limit.** 120 requests per 60 seconds: cache the result, do not verify on every page view
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-licensing-sdk-en.pdf)
