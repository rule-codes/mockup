// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "mockup",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Mockup", targets: ["Mockup"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/highlighting", branch: "main"),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
        .package(url: "https://github.com/rule-codes/picture", branch: "main", traits: ["CPU", "Coder", "Drawing", "Metal", "PNG", "FileCache"]),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-14496-22", branch: "main"),
        .package(url: "https://github.com/rule-codes/titling", branch: "main"),
    ],
    targets: [
        .target(
            name: "Mockup",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .product(name: "Highlighting", package: "highlighting"),
                .product(name: "Numeric", package: "numeric"),
                .product(name: "Picture", package: "picture"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "Titling", package: "titling"),
            ]
        ),
        .testTarget(
            name: "Mockup Tests",
            dependencies: [
                .target(name: "Mockup"),
                .product(name: "Highlighting", package: "highlighting"),
                .product(name: "ISO 14496-22 Test Support", package: "iso-14496-22"),
                .product(name: "Picture", package: "picture"),
                .product(name: "Picture Test Support", package: "picture"),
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
