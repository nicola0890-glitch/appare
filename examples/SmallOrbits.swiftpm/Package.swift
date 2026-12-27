// swift-tools-version: 5.9
import AppleProductTypes
import PackageDescription

let package = Package(
    name: "SmallOrbits",
    platforms: [.iOS("17.0")],
    products: [
        .iOSApplication(
            name: "Small Orbits",
            targets: ["AppModule"],
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .moon),
            accentColor: .presetColor(.indigo),
            supportedDeviceFamilies: [.pad, .phone],
            supportedInterfaceOrientations: [.portrait, .landscapeRight, .landscapeLeft]
        )
    ],
    targets: [.executableTarget(name: "AppModule", path: "Sources")]
)
