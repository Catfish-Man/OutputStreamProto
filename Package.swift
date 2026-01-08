// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let extraSettings: [SwiftSetting] = [
    .enableExperimentalFeature("SuppressedAssociatedTypes"),
    .enableExperimentalFeature("LifetimeDependence"),
    .enableExperimentalFeature("Lifetimes"),
    .enableUpcomingFeature("LifetimeDependence"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("InternalImportsByDefault"),
]

let package = Package(
    name: "OutputStreamPackage",
    products: [
        .library(
            name: "OutputStreamPackage",
            targets: ["OutputStreamPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/apple/swift-collections.git",
            branch: "main",
           // traits: ["UnstableContainersPreview"],
        )
    ],
    targets: [
        .target(
            name: "OutputStreamPackage",
            dependencies: [
              .product(name: "ContainersPreview", package: "swift-collections"),
            ],
            swiftSettings: extraSettings
        ),
        .testTarget(
            name: "OutputStreamPackageTests",
            dependencies: ["OutputStreamPackage"],
            swiftSettings: extraSettings
        ),
    ],
    swiftLanguageModes: [.v6]
)
