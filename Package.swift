// swift-tools-version:5.9
// Swift Package for the HiTechCloud Licensing (ELMS) SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudLicensing",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudLicensing", targets: ["HiTechCloudLicensing"]),
    ],
    dependencies: [
        // CryptoKit on Apple platforms, swift-crypto (same API) on Linux
        .package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"5.0.0"),
    ],
    targets: [
        .target(
            name: "HiTechCloudLicensing",
            dependencies: [.product(name: "Crypto", package: "swift-crypto", condition: .when(platforms: [.linux]))],
            path: "swift/Sources/HiTechCloudLicensing"
        ),
        .testTarget(
            name: "HiTechCloudLicensingTests",
            dependencies: ["HiTechCloudLicensing"],
            path: "swift/Tests/HiTechCloudLicensingTests"
        ),
        .executableTarget(
            name: "HiTechCloudLicensingExample",
            dependencies: ["HiTechCloudLicensing"],
            path: "swift/Examples/Basic"
        ),
    ]
)
