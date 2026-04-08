// swift-tools-version: 6.3
// I require Swift 6.3 because package manifests should be explicit, not vibes.

import PackageDescription

// I define the Keychain package and keep its surface area small on purpose.
let package = Package(
    name: "Keychain",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        // I expose one library product because this package has exactly one job.
        .library(
            name: "Keychain",
            targets: ["Keychain"]
        ),
    ],
    dependencies: [
        .package(path: "../Entities")
    ],
    targets: [
        // I keep the runtime target and the test target separate because that is the whole point of having tests.
        .target(
            name: "Keychain",
            dependencies: ["Entities"]
        ),
        .testTarget(
            name: "KeychainTests",
            dependencies: ["Keychain"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
