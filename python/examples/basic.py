"""Example: credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET."""

from hitechcloud_licensing import ApiError, Licensing


def main() -> None:
    client = Licensing()
    try:
        print(client.products.list_products())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
