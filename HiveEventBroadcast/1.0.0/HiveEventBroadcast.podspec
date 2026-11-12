Pod::Spec.new do |spec|
  spec.name         = "HiveEventBroadcast"
  spec.version      = "1.0.0"
  spec.summary      = "Hive SDK event broadcast for third-party receivers"
  spec.description  = "Publishes Hive SDK lifecycle events as JSON strings to third-party receivers."
  spec.homepage     = "https://github.com/com2usplatform/hivev4-sdk-eventbroadcast-ios"
  spec.documentation_url = "https://developers.hiveplatform.ai/"
  spec.changelog    = "https://github.com/com2usplatform/hivev4-sdk-eventbroadcast-ios/blob/main/CHANGELOG.md"
  spec.license      = { :type => "Apache-2.0", :file => "LICENSE" }
  spec.author       = { "Com2uS Platform Corp." => "cs-platform@com2us.com" }
  spec.platform     = :ios, "13.0"
  spec.swift_version = "5.0"

  spec.source       = {
    :git => "https://github.com/com2usplatform/hivev4-sdk-eventbroadcast-ios.git",
    :tag => "v#{spec.version.to_s}"
  }

  spec.vendored_frameworks = "HiveEventBroadcast.xcframework"
end
