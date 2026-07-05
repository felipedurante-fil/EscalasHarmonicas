// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "EscalasHarmonicas",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .executableTarget(
            name: "EscalasHarmonicas",
            path: "Sources/EscalasHarmonicas",
            resources: [
                .copy("Resources/AppIcon.icns")
            ]
        )
    ]
)
