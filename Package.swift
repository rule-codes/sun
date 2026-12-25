// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "sun",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Sun", targets: ["Sun"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/calendar", branch: "main", traits: ["Gregorian"]),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/trigonometry", branch: "main"),
    ],
    targets: [
        .target(
            name: "Sun",
            dependencies: [
                .product(name: "Angle", package: "angle"),
                .product(name: "Calendar Gregorian", package: "calendar"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Time", package: "time"),
                .product(name: "Trigonometry", package: "trigonometry"),
            ],
            path: "Sources/Sun"
        ),
        .testTarget(
            name: "Sun Tests",
            dependencies: [
                .target(name: "Sun"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Calendar Gregorian", package: "calendar"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Time", package: "time"),
            ],
            path: "Tests/Sun Tests"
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
