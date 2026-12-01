# UBiddingUBiXAdapter

UBidding 天璇 Adapter。

CocoaPods 版本是 `2.12.2.0`。Swift Package Manager 使用 tag `2.12.2-0`。不要选择 `2.12.2.0`，那个 tag 没有 `Package.swift`。

### 使用 Swift Package Manager

```swift
.package(
    url: "https://github.com/ubixai/UBiddingUBiXAdapter.git",
    exact: "2.12.2-0"
)
```

这个包会带上 `UBiddingAdSDK` `4.2.0 及以上` 和 `UBiXMerakSDK` `2.12.2`。`UBiddingAdSDK` 再带上 `UBiXDaq` `2.8.1`。

```objc
@import UBiddingUBiXAdapter;
@import UBiddingAdSDK;
@import UbiXAdSDK;
```

宿主 target 的 Other Linker Flags 增加 `$(inherited) -ObjC`。
