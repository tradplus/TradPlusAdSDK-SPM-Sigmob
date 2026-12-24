# TradPlus Sigmob Adapter Swift Package

Swift Package Manager support for the TradPlus Sigmob adapter (15.21.0).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-Sigmob.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Sigmob.git", .upToNextMinor(from: "15.21.0"))
```

Third-party dependency: Sigmob SDK `5.2.0`. Minimum iOS 12.

## Notes

- In Xcode, select **Up to Next Minor Version** starting at `15.21.0` for this adapter and the main SDK.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.

## Sigmob 5.2.0 compatibility

This package uses the unmodified official WindSDK 5.2.0 binary and WindFoundation 1.13.7 package. It bypasses an incorrect package identity in Sigmob's upstream 5.2.0 manifest. Do not add the upstream `sigmob-adsdk-ios-spm` package separately.
