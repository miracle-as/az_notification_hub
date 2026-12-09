// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "az_notification_hub",
    platforms: [
        .iOS("13.0"),
    ],
    products: [
        // If the plugin name contains "_", replace with "-" for the library name.
        .library(name: "az-notification-hub", type: .static, targets: ["az_notification_hub"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // TODO: Right now we can't use direct package deps because of https://github.com/Azure/azure-notificationhubs-ios/issues/150
        // .package(url: "https://github.com/Azure/azure-notificationhubs-ios.git", .upToNextMajor(from: "3.1.5")),
    ],
    targets: [
        // TODO: Right now we can't use direct package deps because of https://github.com/Azure/azure-notificationhubs-ios/issues/150
        // binaryTarget can be removed once problem is fixed.
        // The official 3.1.5 zip contains an absolute symlink (/Users/matthewp/...) in its macOS slice that
        // current macOS/Xcode refuse to extract. This is the same SDK, rebuilt with only the iOS device and
        // simulator slices (xcodebuild -create-xcframework), hosted as a release asset on our fork.
        .binaryTarget(
            name: "azure-notificationhubs-ios",
            url: "https://github.com/miracle-as/az_notification_hub/releases/download/azure-notificationhubs-ios-3.1.5-ios-only/WindowsAzureMessaging-iOS-3.1.5.xcframework.zip",
            checksum: "1b47c0e743c89402b19f60a4a2d06c69f25e74af1eaea249c753835ac9ccd7e9"
        ),
        .target(
            name: "az_notification_hub",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                // TODO: Right now we can't use direct package deps because of https://github.com/Azure/azure-notificationhubs-ios/issues/150
                // .product(name: "WindowsAzureMessaging", package: "azure-notificationhubs-ios"),
                "azure-notificationhubs-ios",
            ],
            resources: [
                // TODO: If your plugin requires a privacy manifest
                // (e.g. if it uses any required reason APIs), update the PrivacyInfo.xcprivacy file
                // to describe your plugin's privacy impact, and then uncomment this line.
                // For more information, visit:
                // https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
                // .process("PrivacyInfo.xcprivacy"),

                // TODO: If you have other resources that need to be bundled with your plugin, refer to
                // the following instructions to add them:
                // https://developer.apple.com/documentation/xcode/bundling-resources-with-a-swift-package
            ]
        )
    ]
)
