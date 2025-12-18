# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'Nexter' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for Nexter
  pod 'TweeTextField'
  pod 'IQKeyboardManager'
  pod 'Firebase/Messaging'
  pod 'Firebase'
  pod 'Alamofire'
  pod 'SDWebImage'
  pod 'FirebaseAuth'
  pod 'GoogleSignIn'
  pod 'SVProgressHUD'
  pod 'iOSDropDown'
  pod 'Refreshable'
  pod 'FirebaseCrashlytics'
  pod 'FittedSheets'
  pod 'Stripe', '~> 22.8.0'
   pod 'GoogleMaps', '~> 7.4.0'
 pod 'GooglePlaces', '~> 7.4.0'

  post_install do |installer|
      installer.pods_project.targets.each do |target|
        target.build_configurations.each do |config|
          config.build_settings['CODE_SIGN_IDENTITY'] = ''
          config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
        end
      end
    end
  
  
  target 'NexterTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'NexterUITests' do
    # Pods for testing
  end

end
