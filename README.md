# TradPlus Sigmob Adapter Swift Package

Swift Package Manager support for the TradPlus Sigmob adapter (15.20.1).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-Sigmob.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Sigmob.git", exact: "15.20.1")
```

Third-party dependency: Sigmob SDK `5.2.0`. Minimum iOS 12.

## Notes

- Package `15.20.1` uses the unchanged adapter binary from `15.20.0`. The adapter reports version `15.20.0`.
- This package automatically resolves `TradPlusAdSDK` 15.20.1.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.

## Sigmob 5.2.0 compatibility

This package uses the unmodified official WindSDK 5.2.0 binary and WindFoundation 1.13.7 package. It bypasses an incorrect package identity in Sigmob's upstream 5.2.0 manifest. Do not add the upstream `sigmob-adsdk-ios-spm` package separately.
