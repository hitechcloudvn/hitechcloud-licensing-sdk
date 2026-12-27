// Example (not a test): credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
package vn.hitechcloud.licensing;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        LicensingClient client = LicensingClient.fromEnvironment();
        try {
            System.out.println(client.products().listProducts());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
