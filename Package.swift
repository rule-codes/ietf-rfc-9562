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
        ),
        .library(
            name: "IETF RFC 9562 Dependency",
            targets: ["IETF RFC 9562 Dependency"]
        ),
        .library(
            name: "IETF RFC 9562 Test Support",
            targets: ["IETF RFC 9562 Test Support"]
        ),
    ],
    traits: [
        .trait(name: "Coder", description: "A UUID as coder's Textual, which states its text for every format"),
        .trait(name: "Dependency", description: "IETF RFC 9562 Dependency: the UUID generator, random source and hash provider as dependency values"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/dependency",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 9562",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
            ]
        ),
        .target(
            name: "IETF RFC 9562 Dependency",
            dependencies: [
                .target(name: "IETF RFC 9562"),
                .product(name: "Dependency", package: "dependency", condition: .when(traits: ["Dependency"])),
            ]
        ),
        .target(
            name: "IETF RFC 9562 Test Support",
            dependencies: [
                .target(name: "IETF RFC 9562")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "IETF RFC 9562 Dependency Tests",
            dependencies: [
                .target(name: "IETF RFC 9562 Dependency"),
                .product(name: "Dependency Test Support", package: "dependency", condition: .when(traits: ["Dependency"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Dependency"])),
            ]
        ),
        .testTarget(
            name: "IETF RFC 9562 Tests",
            dependencies: [
                .target(name: "IETF RFC 9562"),
                .target(name: "IETF RFC 9562 Test Support"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
            ],
            exclude: [
                "IETF.RFC.9562.UUID Foundation Comparison Tests.swift"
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
