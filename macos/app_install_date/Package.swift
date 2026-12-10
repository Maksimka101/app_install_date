// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "app_install_date",
    platforms: [
        .macOS("10.15"),
    ],
    products: [
        .library(name: "app-install-date", targets: ["app_install_date"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
    ],
    targets: [
        .target(
            name: "app_install_date",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Sources/app_install_date"
        ),
    ]
)
