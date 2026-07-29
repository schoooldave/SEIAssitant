// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SEIAdminDemoCore",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "SEIAdminDemoCore", targets: ["SEIAdminDemoCore"])
    ],
    targets: [
        .target(
            name: "SEIAdminDemoCore",
            path: "SEIAdminDemo/Core"
        ),
        .testTarget(
            name: "SEIAdminDemoCoreTests",
            dependencies: ["SEIAdminDemoCore"],
            path: "Tests/SEIAdminDemoCoreTests"
        )
    ]
)
