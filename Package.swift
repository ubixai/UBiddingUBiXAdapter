// swift-tools-version: 5.9
// Host target Other Linker Flags: $(inherited) -ObjC
import PackageDescription

let package = Package(
    name: "UBiddingUBiXAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "UBiddingUBiXAdapter",
            targets: [
                "UBiddingUBiXAdapterLink",
                "UBiddingUBiXAdapter",
            ]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/ubixai/UBiddingAdSDK.git",
            from: "4.2.0"
        ),
        .package(
            url: "https://github.com/ubixai/UBiXAdSDK.git",
            exact: "2.12.2"
        ),
    ],
    targets: [
        .target(
            name: "UBiddingUBiXAdapterLink",
            dependencies: [
                .product(
                    name: "UBiddingAdSDK",
                    package: "UBiddingAdSDK"
                ),
                .product(
                    name: "UBiXMerakSDK",
                    package: "UBiXAdSDK"
                ),
                "UBiddingUBiXAdapter",
            ],
            path: "SPM/UBiddingUBiXAdapterLink",
            publicHeadersPath: "include"
        ),
        .binaryTarget(
            name: "UBiddingUBiXAdapter",
            path: "UBiddingUBiXAdapter.xcframework"
        ),
    ]
)
