require 'yaml'

pubspec = YAML.load_file(File.join(__dir__, '..', 'pubspec.yaml'))

# Keep equal to syneriseSdkVersion in ios/synerise_flutter_sdk/Package.swift.
SYNERISE_SDK_FRAMEWORK_VERSION = '6.2.0'

# For app extensions only: pod 'SyneriseSDK', :path => '.symlinks/plugins/synerise_flutter_sdk/ios'
Pod::Spec.new do |s|
  s.name          = 'SyneriseSDK'
  s.version       = SYNERISE_SDK_FRAMEWORK_VERSION
  s.summary       = "Synerise iOS SDK (#{SYNERISE_SDK_FRAMEWORK_VERSION}) included in synerise_flutter_sdk #{pubspec['version']}"
  s.homepage      = 'https://synerise.com'
  s.license       = { :type => 'Apache License 2.0', :file => '../LICENSE' }
  s.author        = { 'Synerise' => 'developer@synerise.com' }
  s.platform      = :ios, '15.0'
  s.source        = { :path => '.' }
  s.requires_arc  = true
  s.swift_version = '5.0'

  s.vendored_frameworks = 'Frameworks/SyneriseSDK.xcframework'
  s.frameworks          = 'Foundation', 'UIKit', 'UserNotifications', 'UserNotificationsUI', 'CoreData', 'WebKit', 'SystemConfiguration', 'MobileCoreServices', 'CoreTelephony'
  s.library             = 'sqlite3'
end
