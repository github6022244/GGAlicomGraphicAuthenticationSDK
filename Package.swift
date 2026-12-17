// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "GGAlicomGraphicAuthenticationSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "GGAlicomGraphicAuthenticationSDK",
            targets: ["GGAlicomGraphicAuthenticationSDK"]
        ),
    ],
    targets: [
        .target(
            name: "GGAlicomGraphicAuthenticationSDK",
            dependencies: [
                .target(name: "AlicomCaptcha4")
            ],
            path: "GGAlicomGraphicAuthenticationSDK/Classes/Manager",
            exclude: [],
            sources: nil,
            resources: [
                .copy("../../Assets/AlicomCaptcha4.bundle")
            ],
            publicHeadersPath: ".",
            cSettings: [],
            cxxSettings: [],
            swiftSettings: [],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
                .linkedFramework("Security"),
                .linkedFramework("WebKit"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("AVFoundation"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
                // .unsafeFlags(["-ObjC"])
            ]
        ),
        .binaryTarget(
            name: "AlicomCaptcha4",
            path: "GGAlicomGraphicAuthenticationSDK/Classes/XCFramework/AlicomCaptcha4.xcframework"
        )
    ]
)
