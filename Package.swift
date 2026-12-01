// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "repetition",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Repetition", targets: ["Repetition"])],
    dependencies: [.package(url: "https://github.com/rule-codes/cardinal", branch: "main")],
    targets: [.target(name: "Repetition", dependencies: [.product(name: "Cardinal", package: "cardinal")]), .testTarget(name: "Repetition Tests", dependencies: [.target(name: "Repetition")])],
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
