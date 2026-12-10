Pod::Spec.new do |s|
  s.name             = 'app_install_date'
  s.version          = '0.2.0'
  s.summary          = 'Flutter plugin to get the app installation date.'
  s.description      = 'Returns the original installation date of the app on Android, iOS, and macOS.'
  s.homepage         = 'https://github.com/Maksimka101/app_install_date'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Contributors' => '' }
  s.source           = { :path => '.' }
  s.source_files     = 'app_install_date/Sources/app_install_date/**/*.swift'
  s.dependency       'Flutter'
  s.platform         = :ios, '12.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version    = '5.9'
end
