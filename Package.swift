// swift-tools-version:5.5
import PackageDescription

// This Package.swift mirrors the `Bolts` CocoaPods podspec's `Tasks`
// subspec: it exposes the cross-platform Objective-C task/future
// library under the module name `Bolts`, sourced from `Bolts/Common`.
//
// Following the pattern used by BlocksKit's Package.swift, we simplify:
//
//   * Only the `Tasks` subspec is vended. The `AppLinks` subspec is
//     iOS-only (UIKit/WebKit) and SwiftPM can't express per-platform
//     source inclusion/exclusion, so we drop it rather than sprinkle
//     `#if TARGET_OS_IOS` guards across every iOS-only `.m` file.
//     `Bolts/Common/Bolts.h` already gates the AppLinks umbrella
//     imports with `__has_include` + `TARGET_OS_*`, so the header is
//     happy either way.
//   * Deployment targets are bumped to modern minimums, similar to how
//     BlocksKit bumped away from the ancient floors in its podspec.
let package = Package(
    name: "Bolts",
    platforms: [
        .iOS(.v12),
        .macOS(.v10_13),
        .watchOS(.v4),
        .tvOS(.v12),
    ],
    products: [
        .library(
            name: "Bolts",
            targets: ["Bolts"]
        ),
    ],
    targets: [
        .target(
            name: "Bolts",
            path: "Bolts/Common",
            publicHeadersPath: "."
        ),
        .testTarget(
            name: "BoltsTests",
            dependencies: ["Bolts"],
            path: "BoltsTests",
            exclude: [
                // Info.plist is managed by SwiftPM for the test bundle.
                "BoltsTests-Info.plist",
                "en.lproj",
                // AppLinks lives in the iOS-only subspec that this
                // Package.swift doesn't vend — see the top-of-file note.
                "AppLinkTests.m",
                "AppLinkReturnToRefererViewTests.m",
            ]
        ),
    ]
)
