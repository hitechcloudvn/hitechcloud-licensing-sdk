// Example: credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
// Run: swift run HiTechCloudLicensingExample
import Foundation
import HiTechCloudLicensing

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Licensing()
            let result = try await client.products.listProducts()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
