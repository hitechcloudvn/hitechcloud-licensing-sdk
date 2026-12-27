# HiTechCloud Licensing (ELMS) — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-licensing:0.2.0` (Java 17+).

```java
LicensingClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_LICENSING_KEY"))
    .apiSecret(System.getenv("HITECHCLOUD_LICENSING_SECRET"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
