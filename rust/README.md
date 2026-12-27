# hitechcloud-licensing (Rust)

Official Rust SDK for HiTechCloud Licensing (ELMS). Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-licensing = { git = "https://github.com/hitechcloudvn/hitechcloud-licensing-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_licensing::{Client, Options};

# async fn run() -> Result<(), hitechcloud_licensing::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_LICENSING_URL, HITECHCLOUD_LICENSING_KEY, HITECHCLOUD_LICENSING_SECRET
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
