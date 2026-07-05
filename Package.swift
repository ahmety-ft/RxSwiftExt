// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "RxSwiftExt",
    platforms: [
        .iOS(.v12), .tvOS(.v12), .macOS(.v10_13), .watchOS(.v4)
    ],
    products: [
        .library(name: "RxSwiftExt", targets: ["RxSwiftExt"]),
        .library(name: "RxSwiftExt-Dynamic", type: .dynamic, targets: ["RxSwiftExt"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ahmety-ft/RxSwift.git", branch: "freetrade-dynamic"),
    ],
    targets: [
        .target(
            name: "RxSwiftExt",
            dependencies: [.product(name: "RxAllDynamic", package: "RxSwift")],
            path: "Source"
        ),
        .testTarget(
            name: "RxSwiftExtTests",
            dependencies: ["RxSwiftExt", .product(name: "RxAllDynamic", package: "RxSwift")],
            path: "Tests"
        ),
    ],
    swiftLanguageVersions: [.v5]
)
