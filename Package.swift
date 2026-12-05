// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-9562",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IETF RFC 9562",
            targets: ["IETF RFC 9562"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4122", branch: "main"),
        .package(url: "https://github.com/rule-codes/dependency", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 9562",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 4122", package: "ietf-rfc-4122"),
                .product(name: "Dependency", package: "dependency"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 9562 Tests",
            dependencies: [
                .target(name: "IETF RFC 9562")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
