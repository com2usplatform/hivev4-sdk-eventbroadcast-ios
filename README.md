# HiveEventBroadcast for iOS

> **Official repository** of Com2uS Platform.
> Canonical URL: https://github.com/com2usplatform/hivev4-sdk-eventbroadcast-ios

| | |
| --- | --- |
| Product | Hive v4 |
| Domain | sdk |
| Version | 1.0.0 — see [`CHANGELOG.md`](CHANGELOG.md) |
| Lifecycle | Active |
| Related | [HiveSDK-iOS](https://github.com/Com2uSPlatformCorp/HiveSDK-iOS): Hive SDK for iOS, the publisher of these events |

HiveEventBroadcast is a small dynamic framework through which the Hive SDK for iOS publishes its lifecycle events (`Setup`, `SignIn`, `SignOut`) as JSON strings. A third-party framework registers a listener and receives the events without linking the Hive SDK itself. HiveEventBroadcast has no dependency on the Hive SDK.

Requirements: iOS 13.0 or later. The binary is an `xcframework` with device (arm64) and simulator (arm64, x86_64) slices, built with library evolution enabled, so it can be consumed from any Xcode that supports the Swift 5 language mode.

## Installation

Each release is a `v<version>` tag of this repository. The `xcframework` is committed, so neither path builds anything on your machine. Use exactly one of the two.

### Swift Package Manager

```swift
.package(url: "https://github.com/com2usplatform/hivev4-sdk-eventbroadcast-ios.git", exact: "1.0.0")
```

Then add `HiveEventBroadcast` to the dependencies of your target.

### CocoaPods

The podspec is served from this repository, not from the CocoaPods trunk. Declare both sources in your `Podfile`, then add the pod:

```ruby
source 'https://cdn.cocoapods.org/'
source 'https://github.com/com2usplatform/hivev4-sdk-eventbroadcast-ios.git'

pod 'HiveEventBroadcast', '1.0.0'
```

## Usage

Register a listener once, as early as possible. Registering from `+load` runs before `main()`, so the `Setup` event is never missed and nothing depends on the Hive SDK initialization order. The app target needs the `-ObjC` linker flag for `+load` to run from a static library.

```objc
@import HiveEventBroadcast;

@interface MyReceiver : NSObject <HiveEventBroadcastListener>
@end

@implementation MyReceiver

+ (void)load {
    [HiveEventBroadcastDispatcher addListener:[MyReceiver new]
                                      module:@"MyModule"
                                     version:@"1.0.0"];
}

- (void)onHiveEvent:(NSString *)eventJson {
    NSDictionary *event = [NSJSONSerialization JSONObjectWithData:
        [eventJson dataUsingEncoding:NSUTF8StringEncoding] options:0 error:nil];
    NSDictionary *body = event[@"body"] ?: @{};
    NSString *type = event[@"eventType"];

    if ([type isEqualToString:@"SignIn"]) {
        // body[@"accountId"], body[@"vidType"]
    } else if ([type isEqualToString:@"Setup"]) {
        // body[@"did"], body[@"gameId"], body[@"appId"], body[@"language"]
    }
    // Ignore event types you do not handle.
}

@end
```

The same API is available from Swift:

```swift
HiveEventBroadcastDispatcher.addListener(_ listener: HiveEventBroadcastListener, module: String, version: String)
HiveEventBroadcastDispatcher.removeListener(module: String)
```

`module` is the registration key; registering again with the same `module` replaces the earlier listener. `version` is reported for diagnostics only.

### Events

```json
{"body":{"accountId":"12345","vidType":"v4"},"eventType":"SignIn","version":"1.0.0"}
```

| `eventType` | `body` keys | When |
| --- | --- | --- |
| `Setup` | `did`, `gameId`, `appId`, `language` | Hive SDK initialization finished |
| `SignIn` | `vidType`, `accountId` | Sign-in succeeded. `vidType` is `v4`, `v1` or `c2s` |
| `SignOut` | `accountId` | Sign-out. The value captured before the account is cleared |

`version` is the HiveEventBroadcast version, not the Hive SDK version. Keys without a value are omitted from `body`. Callbacks always arrive on the main thread. Unknown event types may appear in later versions; ignore the ones you do not handle.

## Support

GitHub Issues are not used as a support channel for this repository. Please use the channels below for questions, bug reports, feature requests, and customer inquiries.

| Purpose | Channel |
| --- | --- |
| Questions, bug reports, feature requests | <cs-platform@com2us.com> |
| Security vulnerabilities | Private report only, see [`SECURITY.md`](SECURITY.md) |

GitHub is not an official customer support channel, and we do not commit to response or resolution timelines here. External pull requests are not accepted; see [`CONTRIBUTING.md`](CONTRIBUTING.md).

## License

Licensed under the Apache License, Version 2.0. See [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).
