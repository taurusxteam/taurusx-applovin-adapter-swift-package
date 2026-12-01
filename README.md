# TaurusX AppLovin Adapter for iOS

An iOS adapter for integrating TaurusX ads with AppLovin, distributed through Swift Package Manager (SPM).

> [!IMPORTANT]
> The public CocoaPods Specs repository becomes read-only on **December 2, 2026**; from that date no new versions can be published through it.
>
> To continue receiving adapter updates, we recommend using Swift Package Manager. This is the dedicated SPM distribution repository for the TaurusX AppLovin Adapter.

## Requirements

The adapter requires iOS 13.0 or later and Xcode 16 or later, in line with the requirements of its SDK dependencies.

## Installation

1. In Xcode, choose **File > Add Package Dependencies…**.
2. Enter the repository URL:

   ```text
   https://github.com/taurusxteam/taurusx-applovin-adapter-swift-package.git
   ```

3. Choose a published adapter version, for example `1.3.1`, and set the dependency rule to **Up to Next Major Version**.
4. Click **Add Package** and add the `TaurusxAppLovinAdapter` product to your app target.

**The TaurusX SDK and AppLovin SDK are included automatically as dependencies. You do not need to add them separately.**

For SDK initialization and platform configuration, see the [AppLovin integration guide](https://publisher.taurusx.com/knowledge/ios/max.html).

## Migration Guide

### Migrating from the Previous SPM Repository

If your project currently integrates the AppLovin Adapter through:

```text
https://github.com/taurusxteam/taurusx-ads-sdk-ios.git
```

Remove the previous adapter product reference and add this repository using the installation steps above. Remove the previous package dependency if it is no longer used.

SPM support for this adapter is no longer maintained in the previous repository. Future SPM updates will be provided through this repository.

### Migrating from CocoaPods

Remove `TaurusxAdsSDK/AppLovinAdapter` and the SDK dependencies involved in this migration from your `Podfile`, run `pod install`, then add this package using the installation steps above.

Include each SDK and adapter only once in your app target to avoid duplicate integration.

## Documentation

- [AppLovin Integration Guide](https://publisher.taurusx.com/knowledge/ios/max.html)
- [TaurusX iOS SDK Documentation](https://publisher.taurusx.com/knowledge/ios/taurusx.html)
