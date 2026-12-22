Pod::Spec.new do |s|
  s.name = 'OSYongxinRingSDK'
  s.version = '1.0.0'
  s.summary = 'Yongxin ChipletRing iOS binary for uts-yongxin-ring-sdk.'
  s.homepage = 'https://github.com/ChenZhenChun/yongxin-ring-native-sdk'
  s.license = { :type => 'Commercial', :text => 'Copyright belongs to the respective SDK owners.' }
  s.author = 'ChenZhenChun'
  s.source = { :git => "#{s.homepage}.git", :tag => "ios-v#{s.version}" }
  s.platform = :ios, '13.0'
  s.vendored_frameworks = 'ios/Frameworks/BCLRingSDK.xcframework'
  s.frameworks = 'CoreBluetooth', 'Foundation', 'UIKit', 'Combine'
  s.libraries = 'sqlite3', 'z', 'c++', 'compression'
  # Imported by BCLRingSDK 1.2.20's public Swift module. Match the vendor demo lockfile.
  s.dependency 'Foil', '5.1.2'
  s.dependency 'NordicDFU', '4.17.0'
  s.dependency 'RxRelay', '6.9.0'
  s.dependency 'RxSwift', '6.9.0'
  s.dependency 'SwiftDate', '7.0.0'
  s.dependency 'SwiftyBeaver', '1.9.5'
  s.dependency 'ZIPFoundation', '0.9.20'
end
