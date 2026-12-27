//! Example: credentials come from `HITECHCLOUD_LICENSING_KEY` / `HITECHCLOUD_LICENSING_SECRET`.
//! Run with `cargo run --example basic`.

use hitechcloud_licensing::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.products().list_products().await?;
    println!("{result}");
    Ok(())
}
