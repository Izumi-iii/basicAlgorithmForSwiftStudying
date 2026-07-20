// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "BasicAlgorithmForSwiftStudying",
    products: [
        .library(
            name: "Algorithms",
            targets: ["Algorithms"]
        ),
        .executable(
            name: "Runner",
            targets: ["Runner"]
        )
    ],
    targets: [
        .target(
            name: "Algorithms"
        ),
        .executableTarget(
            name: "Runner",
            dependencies: ["Algorithms"]
        ),
        .testTarget(
            name: "AlgorithmsTests",
            dependencies: ["Algorithms"]
        )
    ],
    swiftLanguageModes: [.v6]
)
