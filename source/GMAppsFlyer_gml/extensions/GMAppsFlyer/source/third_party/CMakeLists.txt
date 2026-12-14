cmake_minimum_required(VERSION 3.18)

# =============================================================================
# third_party: the AppsFlyer SDKs.
#
#  - iOS: AppsFlyerLib.xcframework (AppsFlyer iOS SDK 7.1.0, static, from the GitHub release
#    https://github.com/AppsFlyerSDK/AppsFlyerFramework/releases/tag/7.1.0, asset AppsFlyerLib.xcframework.zip),
#    trimmed to its two iOS slices (ios-arm64, ios-arm64_x86_64-simulator) by tools/mac/trim_appsflyer_xcframework.sh
#    so it has no symlinks and survives a copy through Windows. The same script zips it into the extension's
#    iOSSourceFromMac/AppsFlyerLib.zip, which the game's Xcode project links (iosThirdPartyFrameworkEntries in
#    GMAppsFlyer.yy). The copy here only gives the headers to compile src/ios; none of it goes into
#    GMAppsFlyer.xcframework.
#  - Android: no native code (the extension is Java; the SDK comes from Gradle: com.appsflyer:af-android-sdk:7.0.4).
#  - HTML5: GMAppsFlyer.js loads AppsFlyer's Web SDK from websdk.appsflyer.com at run time.
#  - Windows, macOS, Linux: no SDK (src/native is a stub).
# =============================================================================

add_library(ext_third_party INTERFACE)

if(APPLE AND (CMAKE_OSX_SYSROOT MATCHES "iphone"))
  set(AF_XCFRAMEWORK "${CMAKE_CURRENT_LIST_DIR}/AppsFlyerLib.xcframework"
      CACHE PATH "AppsFlyerLib.xcframework (iOS SDK 7.1.0)")
  get_filename_component(AF_XCFRAMEWORK "${AF_XCFRAMEWORK}" ABSOLUTE)
  # Compile against the simulator slice's headers: its AppsFlyerLib-Swift.h has both the arm64 and the x86_64
  # sections, while the device slice's has arm64 only and stops an x86_64 simulator compile with
  # "#error unsupported Swift architecture". The Objective-C API is the same in both slices.
  set(_af_slice "${AF_XCFRAMEWORK}/ios-arm64_x86_64-simulator")
  if(NOT EXISTS "${_af_slice}/AppsFlyerLib.framework/Headers/AppsFlyerLib.h")
    message(FATAL_ERROR "[third_party] AppsFlyerLib.xcframework not found. Searched: "
                        "${_af_slice}/AppsFlyerLib.framework/Headers/AppsFlyerLib.h "
                        "(run tools/mac/trim_appsflyer_xcframework.sh)")
  endif()
  target_compile_options(ext_third_party INTERFACE "-F${_af_slice}")
  message(STATUS "[third_party] AppsFlyerLib headers: ${_af_slice}")
endif()

set(EXT_TP_RUNTIME_DLLS "" PARENT_SCOPE)
