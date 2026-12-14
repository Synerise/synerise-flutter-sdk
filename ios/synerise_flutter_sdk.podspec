Pod::Spec.new do |s|
  s.name             = 'synerise_flutter_sdk'
  s.version          = '3.2.0'
  s.summary          = 'Synerise SDK plugin for Flutter'
  s.description      = 'Flutter plugin for Synerise SDK'
  s.homepage         = 'http://synerise.com'
  s.license          = { :type => "Apache License 2.0", :file => "../LICENSE" }
  s.author           = { 'Synerise' => 'developer@synerise.com' }
  s.source           = { :path => '.' }
  s.source_files = 'synerise_flutter_sdk/Sources/synerise_flutter_sdk/**/*.{h,m}'
  s.public_header_files = 'synerise_flutter_sdk/Sources/synerise_flutter_sdk/include/**/*.h'
  s.dependency 'Flutter'
  # Only one pod may vendor the xcframework: if the Podfile has the SyneriseSDK pod with :path (app extensions), depend on it.
  podfile = Pod::Config.instance.podfile
  sdk_pod = podfile && podfile.dependencies.find { |d| d.name == 'SyneriseSDK' }
  if sdk_pod.nil?
    s.vendored_frameworks = 'Frameworks/SyneriseSDK.xcframework'
  elsif sdk_pod.external_source && sdk_pod.external_source[:path]
    s.dependency 'SyneriseSDK'
  else
    raise Pod::Informative, "synerise_flutter_sdk includes the SyneriseSDK framework. In your Podfile, replace `#{sdk_pod}` with: pod 'SyneriseSDK', :path => '.symlinks/plugins/synerise_flutter_sdk/ios'"
  end
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
end
