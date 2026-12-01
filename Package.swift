// swift-tools-version: 5.6

import PackageDescription

let package = Package(
    name: "TaurusxAppLovinAdapter",
    platforms: [.iOS("12.0")],

    products: [
        .library(
            name: "TaurusxAppLovinAdapter",
            targets: ["TaurusxAppLovinAdapterTarget"]
        )
    ],

    dependencies: [
        .package(
            url: "https://github.com/taurusxteam/taurusx-ads-swift-package.git",
            from: "1.21.1"
        ),
        .package(
            url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git",
            exact: "13.7.0"
        )
    ],

    targets: [
        .target(
            name: "TaurusxAppLovinAdapterTarget",
            dependencies: [
                .target(name: "TaxAppLovinAdapter"),
                .product(
                    name: "TaurusxAdsSDK",
                    package: "taurusx-ads-swift-package"
                ),
                .product(
                    name: "AppLovinSDK",
                    package: "AppLovin-MAX-Swift-Package"
                )
            ],
            path: "TaurusxAppLovinAdapterTarget"
        ),
        .binaryTarget(
            name: "TaxAppLovinAdapter",
            url: "https://github.com/taurusxteam/taurusx-applovin-adapter-swift-package/releases/download/1.3.1/TaxAppLovinAdapter.zip",
            checksum: "5613845d08a647431c76c1fe023244ed5f6577115dfd8cdb7d8ce5ce296a0bc7"
        )
    ]
)
