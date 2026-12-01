// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorDeviceIntegrity",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorDeviceIntegrity",
            targets: ["DeviceIntegrityPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "DeviceIntegrityPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/DeviceIntegrityPlugin"),
        .testTarget(
            name: "DeviceIntegrityPluginTests",
            dependencies: ["DeviceIntegrityPlugin"],
            path: "ios/Tests/DeviceIntegrityPluginTests")
    ]
)
