# GMAppsFlyer

[AppsFlyer](https://www.appsflyer.com) mobile attribution for GameMaker: one GML API (`appsflyer_*`) over AppsFlyer's
own SDKs. It is made with YoYo's extgen, in the same style as YoYo's GMEXT extensions. Its API has the same shape as
GMAdjust (same status numbers, same `*_listener` and callback rules), so a game can switch between the two.

| Platform | AppsFlyer SDK | How it ships |
|---|---|---|
| Android | Android SDK **7.0.4** (`com.appsflyer:af-android-sdk`) + Install Referrer 2.2 | Gradle (injected by the extension) |
| iOS | iOS SDK **7.1.0** (`AppsFlyerLib.xcframework`, static) | bundled in the extension (`iOSSourceFromMac/AppsFlyerLib.zip`); no CocoaPods |
| HTML5 | Web SDK (PBA, People-Based Attribution) | loaded from `websdk.appsflyer.com` by `appsflyer_start` |
| Windows, macOS, Linux | none (AppsFlyer has no desktop SDK) | a small stub library: every call returns `NotSupported`, every callback runs once with a failure |

Covered:

- init with the dev key (and the Apple app id), start with a callback, debug logging, customer user id, currency;
- in-app events with values, revenue events, ad revenue (ROI360 ad revenue connector), purchase validation (ROI360);
- conversion data (organic or campaign, first launch);
- deep links: Unified Deep Linking, direct and deferred, OneLink app links / universal links / a URI scheme;
- iOS: App Tracking Transparency (prompt, status, waiting for the answer before start), SKAdNetwork on/off;
- privacy: DMA consent, TCF from the game's CMP, anonymize, stop / resume, sharing filter, no advertising ids;
- uninstall measurement (FCM token on Android, APNs token on iOS);
- reading the AppsFlyer id.

This extension is not made or endorsed by AppsFlyer. The AppsFlyer SDKs are AppsFlyer's, under their own terms.

## When to use it

**A good choice for:**

- Phone games that pay for ads and need to know which campaign brought each player, with an AppsFlyer account.
- Following installs, purchases, ad income and links that open the game, with the same call shape as GMAdjust.

**Better with something else:**

- Learning how players play, such as where they stop: GMGameAnalytics is made for that, also on computers.
- Games that don't pay for ads: the App Store and Google Play already show your downloads, with nothing to add.
- Computer games: AppsFlyer has no SDK there, so every call answers NotSupported.

## Status

Checked on 2026-12-09 (Windows, macOS, HTML5) and 2026-12-13 (Android, iOS, Linux), runtime 2024.14.4.268. The demo's
self-test checks the extension's contract: calls before init, argument checks, every call's status, and that every
callback runs exactly once. It runs with placeholder keys, which AppsFlyer refuses, unless you give it yours.

| Platform | Built | Autotest |
|---|---|---|
| Windows x64 | yes (VS 2022) | **49/49 pass** |
| macOS universal | yes (Xcode 27.2) | **49/49 pass** |
| HTML5 | yes (Igor `HTML5 zip`) | **49/49 pass** in headless Edge. The Web SDK really loaded (PBA plugin 0.0.70) and AppsFlyer's server gave the page a web user id. |
| Android | yes (Gradle, minSdk 23, target 36) | **48/48 pass with a real dev key against AppsFlyer's servers**, on an Android 15 emulator (details below). No real phone yet. |
| iOS | yes: xcframework (device + simulator) and the demo app | **46/46 pass** on the iOS 27 simulator with placeholder keys, in 3 of 4 runs of the final code: AppsFlyer answers and refuses them (HTTP 400). In the other run the SDK never answered the purchase validation within 60 s. No real key or iPhone yet. |
| Linux x64 | yes (clang, Ubuntu 22.04, glibc 2.34) | **49/49 pass** |

### What AppsFlyer's servers answered (Android, 2026-12-13)

Test app `com.kaguva.gmappsflyer`, SDK 7.0.4, read from the SDK's debug log:

| Request | Answer |
|---|---|
| Install (`appsflyer_start`) | 200 `ok`; the start callback says `success` |
| Conversion data | 200 `"af_status":"Organic"`; the listener gets `success`, first launch, Organic |
| Deferred deep link | 200 `"found":false`; the listener gets `NotFound` (no link was used) |
| `af_level_achieved`, `af_tutorial_completion`, `af_purchase`, `af_content_view` | 200 `ok` each; `log_event_ex`'s callback says `success` |
| Ad revenue | 200 `"Received":"OK"` |
| Purchase validation | **401**: "Purchase validation is not enabled for this app in AppsFlyer"; the callback reports the failure |
| `appsflyer_stop(true)`, then two events | nothing is sent; the calls return `Stopped` |
| `appsflyer_stop(false)` and start, then two events | 200 `ok` each |
| Game to the background and back | a new launch, 200 `ok` |

Not tried: attribution to a campaign, a OneLink that is found, a validated purchase, uninstall tokens.

## Quick start

```gml
// Create event of a persistent controller object, in the first room.
// 1. Settings and listeners (before init)
appsflyer_set_debug(true);   // the SDK's own log: logcat / Xcode console / browser console
appsflyer_set_conversion_data_listener(function(_data) {
    // _data: AppsFlyerConversionData. af_status is "Organic" or "Non-organic".
    if (_data.success && _data.is_first_launch) show_debug_message("install from: " + _data.media_source);
});
appsflyer_set_deep_link_listener(function(_link) {
    // _link: AppsFlyerDeepLinkData (Unified Deep Linking): the OneLink that opened the game, or a deferred one
    if (_link.status == AppsFlyerDeepLinkStatus.Found) open_level(_link.deep_link_value);
});
appsflyer_set_att_wait_timeout(30);   // iOS: wait up to 30 s for the ATT answer before the first start

// 2. Init: the dev key (AppsFlyer > App settings) and, on iOS, the App Store id. "" uses the extension's options.
appsflyer_init("", "");

// 3. After your consent screen
appsflyer_set_consent(AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.Yes);
appsflyer_request_tracking_authorization(function(_status) {});   // iOS only; elsewhere the callback gets Unavailable
appsflyer_start(function(_res) {
    if (!_res.success) show_debug_message("AppsFlyer start: " + _res.error_message);
});

// 4. Anywhere afterwards
appsflyer_log_event("af_level_achieved", json_stringify({ af_level: 3, af_score: 1200 }));
appsflyer_log_revenue_event("af_purchase", 1.99, "USD", json_stringify({ af_content_id: "gems_100" }));
appsflyer_log_ad_revenue("googleadmob", AppsFlyerMediationNetwork.GoogleAdMob, "USD", 0.002, "");
```

## API

The full reference is [docs/FUNCTIONS.md](docs/FUNCTIONS.md), generated from the extension's `spec.gmidl`. The rules:

- **Order:** settings and listeners, then `appsflyer_init`, then `appsflyer_start`, then events. Events logged after
  init and before start wait in the SDK's queue. Calls that need init return `NotInitialized` before it.
- **Status:** every function returns an `AppsFlyerStatus` (`Ok` = 0) or a value. `appsflyer_get_last_error()`
  explains the last one that was not `Ok`, e.g. `appsflyer_log_event: values_json is not a JSON object`. The numbers
  are GMAdjust's `AdjustStatus`, plus `Stopped` (-7).
- **Sessions:** call `appsflyer_start` once per launch. The extension starts a new session each time the game comes back
  to the front. A second call in the same session sends nothing and gives the session's answer again. After
  `appsflyer_stop(false)`, call `appsflyer_start` again.
- **Callbacks run exactly once,** on the game's thread, through extgen's callback queue: the start callback, an
  event's, a validation's, the ATT prompt's. When the call fails before reaching the SDK, the function returns the
  reason and the callback still runs once, with `success = false`.
- **Listeners** (conversion data, deep links) run each time the SDK has new data. What arrives before a listener is
  set is kept (the latest of each) and handed to it when it is set.
- **Values** are a JSON object as text (`json_stringify({...})`), or `""` for none. Numbers stay numbers. Lists
  (domains, partners) are comma-separated text.
- **`Ok` on an event** means the SDK took it. Use `appsflyer_log_event_ex` for AppsFlyer's answer.

### Platform support

| Function | Android | iOS | HTML5 | Windows / macOS / Linux |
|---|---|---|---|---|
| init, start, `log_event`, `log_event_ex`, `log_revenue_event`, customer user id, `stop`, `get_appsflyer_id` | yes | yes | yes | `NotSupported` |
| `set_consent` | yes | yes | yes: under GDPR without data-usage consent, measurement is turned off | `NotSupported` |
| `set_currency_code` | yes | yes | yes (added to revenue events as `af_currency`) | `NotSupported` |
| conversion data, deep links, OneLink settings, `set_deep_link_timeout` | yes | yes | `NotSupported` | `NotSupported` |
| `log_ad_revenue`, `validate_and_log_purchase` | yes | yes | `NotSupported` | `NotSupported` |
| TCF, anonymize, sharing filter, min time between sessions, additional data, no advertising ids | yes | yes | `NotSupported` | `NotSupported` |
| `set_uninstall_token` | yes (FCM token) | yes (APNs device token, hex) | `NotSupported` | `NotSupported` |
| ATT (`request_tracking_authorization`, `get_tracking_authorization_status`, `set_att_wait_timeout`), `set_disable_skadnetwork`, `set_use_uninstall_sandbox` | `NotSupported` | yes | `NotSupported` | `NotSupported` |

`appsflyer_get_tracking_authorization_status()` is `Unavailable` (-1) outside iOS, and
`appsflyer_request_tracking_authorization` calls its callback once with `Unavailable` there.

## Extension options

Set them in the extension's options in the IDE (never commit real keys):

| Option | What |
|---|---|
| `DevKey` | Your AppsFlyer dev key, used when `appsflyer_init` gets `""` (Android, iOS) |
| `iOSAppId` | The App Store id (digits, `id` is stripped), used when `appsflyer_init` gets `""` as app id |
| `WebDevKey` | The Web Dev Key of your brand bundle (HTML5, a UUID). The demo passes it to `appsflyer_init` |
| `iOSTrackingText` | The ATT prompt's text (`NSUserTrackingUsageDescription`) |
| `EnableAppLinks`, `OneLinkHost`, `OneLinkPathPrefix` | Android App Links intent filter and iOS associated domain (`applinks:`) for your OneLink |
| `EnableUriScheme`, `UriScheme` | A custom URI scheme (`yourgame://`) on Android and iOS |

## Platform notes

- **SDK 7 sessions (Android, iOS):** `start` sends nothing until the SDK's *session ready* listener has run, so the
  extension registers it at init and starts from there. On Android the SDK only sees a game that is already on screen
  when init gets the **Activity** as its context; with the application context the first session never starts, and no
  error says so.
- **Android:** the SDK comes from Gradle with the Install Referrer library. AppsFlyer's manifest sets
  `android:allowBackup="true"`: keep GameMaker's Android option *Allow Backup* on (`option_android_attribute_allow_backup`),
  or Gradle's manifest merge fails with `Attribute application@allowBackup value=(false) ... is also present at
  [com.appsflyer:af-android-sdk:7.0.4]`. GameMaker's manifest already has a `tools:replace` on `<application>`, so the
  extension cannot add its own. Links: the extension passes new intents to the SDK (`onNewIntent` sets the activity's
  intent) and hands the launch intent over at `appsflyer_start`.
- **iOS:** `AppsFlyerLib.xcframework` is static and partly Swift. The extension's linker flags add the Swift runtime's
  library folders, because the game's Xcode project has no Swift file of its own (without them the link fails on
  `__swift_FORCE_LOAD_$_swiftCompatibility56` and similar). GameMaker pastes those flags into `project.pbxproj` as
  they are, so they are written as quoted, comma-separated items. Universal links and URI-scheme opens reach the
  SDK through the runner's app delegate (`iPad_RunnerAppDelegate`), whose two link methods the extension wraps at
  load time; links that arrive before `appsflyer_start` are kept and handed over at start. The ATT wait is done by the
  extension (AppsFlyer deprecated `waitForATTUserAuthorization`): `appsflyer_start` waits while the status is
  `NotDetermined`, up to `appsflyer_set_att_wait_timeout` seconds.
- **HTML5:** the Web SDK is AppsFlyer's PBA snippet, loaded by `appsflyer_start` (so it never loads before your
  consent screen). Its calls (checked against the live `websdk.appsflyer.com` script, PBA plugin 0.0.70):
  `AF('pba','event',{eventType:'EVENT', eventName, eventValue, eventRevenue})`, `AF('pba','setCustomerUserId', id)`,
  `enableMeasurement` / `disableMeasurement`, and `getAfWebUserId()` for `appsflyer_get_appsflyer_id`. The Web SDK
  does not answer each event: `log_event_ex`'s callback says the event was handed to the Web SDK. Ad blockers often
  block `websdk.appsflyer.com`; then the start callback reports the failure.

## Demo

`source/GMAppsFlyer_gml/GMAppsFlyer.yyp`: a menu with one page per feature (number keys or clicks), plus the
self-test. It uses placeholder keys unless the extension's options have yours.

1. **Setup and privacy:** keys, init / start state, the AppsFlyer id, customer user id, stop / resume, anonymize,
   DMA consent, TCF, the ATT prompt.
2. **Events and revenue:** events with and without values, an event with AppsFlyer's answer, a revenue event, ad
   revenue for two mediations, purchase validation, and a refused value.
3. **Attribution, links:** the last conversion data and deep link, with every field.
4. **Self-test:** every check of this run.

### Autotest

The autotest starts with the environment variable `GMAF_AUTOTEST=1`, the argument `-autotest`, the URL
`index.html?autotest=1` (HTML5), or the macro `AF_DEMO_FORCE_AUTOTEST` (the Android and iOS test builds set it in their
copy of the project). It runs the checks, waits for every callback (then 3 s more, to catch a second call), visits
every page, writes `gmappsflyer_autotest_log.txt` to the save folder and quits on desktop. The log ends with
`done RESULT=PASS` or `RESULT=FAIL`.

- Windows: `tools/windows/af_build.ps1` builds the DLL; `tools/windows/af_task.ps1` runs the demo as a scheduled task
  in the logged-in desktop session (`af_run.ps1` does the run).
- macOS: `bash tools/mac/af_run_mac.sh` builds the dylib and the game data and runs it.
- iOS simulator: `bash tools/mac/af_ios_sim.sh` builds the xcframework, the Xcode project (Igor), the app for the
  simulator without signing, and runs it in its own simulator `gmappsflyer_autotest_sim`.
- Android emulator: `tools/mac/af_emulator.sh` runs an autotest APK on the Mac mini's emulator.
- Android APK: `powershell -ExecutionPolicy Bypass -File tools\android\build_android.ps1 [-Autotest]`. It signs with
  the debug key, with the toolchain in `D:\Android`. `-KeyFile <file with a line dev_key=...>` makes a real-server test:
  the key goes into a temporary copy only. That APK holds the key: delete it after the test, and run
  `tools/mac/redact_log.py` on the log.

## Building

Edit only `spec.gmidl` and the code in `source/src/` and `AndroidSource/Java/GMAppsFlyer.java`, then regenerate with
extgen on the Mac (`~/tools/extgen/extgen --config config.json`, on a copy; it rewrites CMake files). After **every**
extgen run:

1. `python tools/make_ext_yy.py` puts back the extension's options, Gradle and manifest injection, iOS frameworks,
   plist / entitlements, linker flags and target masks (it keeps extgen's function list).
2. `python tools/sync_js_functions.py` mirrors the function list into the HTML5 file (`gmaf_js_<name>`) and checks
   that `GMAppsFlyer.js` defines exactly those functions.
3. `perl tools/patch_extcore_web.pl source/GMAppsFlyer_gml/scripts/ExtensionCore_api/ExtensionCore_api.gml` puts back
   the fix for extgen's callback handles in the browser.
4. `python tools/gen_reference.py` rewrites `docs/FUNCTIONS.md`.

| Target | Command (in `source/GMAppsFlyer_gml/extensions/GMAppsFlyer/source`) | Output |
|---|---|---|
| iOS | `bash tools/mac/trim_appsflyer_xcframework.sh` once (downloads AppsFlyerLib 7.1.0, keeps the two iOS slices), then `cmake --preset ios-xcframework-release` and `cmake --build out/build/ios-xcframework-release --config Release --target package_ios_xcframework` | `iOSSourceFromMac/GMAppsFlyer.zip` (+ `AppsFlyerLib.zip`) |
| Windows | `cmake --preset win-x64-release` then `cmake --build --preset win-x64-release` | `GMAppsFlyer.dll` |
| macOS | `cmake --preset macos-release` then `cmake --build --preset macos-release` | `libGMAppsFlyer.dylib` (universal) |
| Linux | `cmake --preset linux-clang-x64-release` then `cmake --build --preset linux-clang-x64-release` | `libGMAppsFlyer.so` |

Android needs no native build: Gradle fetches the SDK.

### HTML5 notes

extgen's HTML5 path has the bugs GMGameAnalytics and GMSensors found; the same fixes are here:

1. The dispatcher got `undefined` (an extension function used as a value): the script `GMAppsFlyer_web` (part of the
   extension) builds it with a real function and fills the shared buffers, because in the browser `buffer_read`
   stops at a buffer's used size.
2. Every callback got handle 0 (`int64(ptr(method))` is 0 in the browser): `patch_extcore_web.pl`.
3. The JS never asks GML to grow its callback buffer (a grown buffer reads as garbage): it sends what fits each frame.

The project's HTML5 options use WebGL **Required** (`option_html5_webgl: 1`).

## Copying it into a game

Copy the `GMAppsFlyer` extension (with `iOSSourceFromMac/`), the `ExtensionCore` extension and the scripts
`ExtensionCore_api`, `ExtensionCore_exports`, `GMAppsFlyer_API` and `GMAppsFlyer_web` into your project. Android needs
`minSdk` 23 or higher and *Allow Backup* on; iOS 13 or higher (ATT needs 14).

## Support

GMAppsFlyer is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.

## Licence

GMAppsFlyer: free to use, also in games you sell. Your game's credits must say "Uses GMAppsFlyer by Kaguva Games". See [LICENSE](LICENSE).
