// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AMRAdapterBigo",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AMRAdapterBigo",
            targets: ["AMRAdapterBigo"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.85")
    ],
    targets: [
        .target(
            name: "AMRAdapterBigo",
            dependencies: [
                "AMRAdapterBigoLib",
                "BigoADS",
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterBigo",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterBigoLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-BIGO/releases/download/6.3.0/AMRAdapterBigo.xcframework.zip",
            checksum: "e18a0bdb96b21573c708b47adf8f496d28a58241189464b41313181a26d8d897"
        ),
        .binaryTarget(
            name: "BigoADS",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-BIGO/releases/download/6.3.0/BigoADS.xcframework.zip",
            checksum: "ec84c633381e6702379801fdd16e3fc2eacf3722279f86892f458c8b888e29c9"
        )
    ]
)
