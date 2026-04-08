// swift-tools-version: 6.3
// I require Swift 6.3 because I would rather state the rule than let the toolchain guess.

import PackageDescription

// I define the Entities package, which is the foundation layer and therefore should stay simple.
let package = Package(
    name: "Entities",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
    ],
    products: [
        .library(
            name: "Entities",
            targets: ["Entities"]
        ),
    ],
    targets: [
        // I keep the model target tiny and give tests their own lane.
        .target(
            name: "Entities"
        ),
        .testTarget(
            name: "EntitiesTests",
            dependencies: ["Entities"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
