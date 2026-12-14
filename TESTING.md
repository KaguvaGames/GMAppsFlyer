# Testing GMAppsFlyer with real keys on real devices

The autotest proves the extension's contract with placeholder keys: every call's status, the argument checks, and
that every callback runs exactly once. It cannot prove that AppsFlyer **accepts** the data: that needs your dev key,
an app registered in AppsFlyer, and a real phone. This is the list to go through once, and again after an SDK
update.

Never commit the keys. Put them in the extension's options in your own copy (or in your game), not in this repo.

## Done so far

2026-12-13, Android 15 emulator, real dev key, app `com.kaguva.gmappsflyer`: checks **1, 2 and 3 pass** in the demo and in
the SDK's log (README, *What AppsFlyer's servers answered*); 4 for the AdMob banner only; 10 for stop and resume only.
AppsFlyer's dashboard was not looked at. Check 5 needs purchase validation turned on for the app (AppsFlyer answered 401).
Everything else is still to do, and nothing has run on a real phone.

## What you need

- An AppsFlyer account with the app registered: the **dev key** (AppsFlyer > *App settings*), for iOS the
  **App Store id**, for HTML5 a brand bundle's **Web Dev Key**.
- A test device registered in AppsFlyer (*SDK integration tests* / *Test devices*), with its advertising id (Android)
  or IDFV/IDFA (iOS), so its installs are not attributed as organic by mistake.
- For deep links: a **OneLink** template in AppsFlyer with your Android package / signature and iOS bundle / team id
  set (AppsFlyer then serves `assetlinks.json` and `apple-app-site-association` for you).

## Set up the demo

1. In `source/GMAppsFlyer_gml`, open the extension's options and set `DevKey`, `iOSAppId` (and `WebDevKey` for HTML5).
   The demo's menu then says "The demo uses the keys in the extension's options".
2. For deep links: `EnableAppLinks` on, `OneLinkHost` = your OneLink domain (`yourgame.onelink.me`),
   `OneLinkPathPrefix` = your template id (`/abcd`). For a URI scheme: `EnableUriScheme` on, `UriScheme`.
3. Android: package `com.kaguva.gmappsflyer` (or yours). The OneLink template needs the SHA-256 of the key the
   APK is signed with (`tools/android/build_android.ps1` signs with the debug key).
4. iOS: your team, a bundle id with *Associated Domains* turned on, and a provisioning profile that includes it.

## Checks

Do them on a fresh install unless the line says otherwise. Watch the SDK's own log at the same time
(`appsflyer_set_debug(true)` is on in the demo): Android `adb logcat` filtered on `AppsFlyer`, iOS the Xcode console
(`[AppsFlyerSDK]`).

| # | Platform | Do | Expect |
|---|---|---|---|
| 1 | Android, iOS | Install, open the demo | Footer: `started`. Setup page: the start callback says `success`. The AppsFlyer id is set. In AppsFlyer's *SDK integration test* page: an install for your device. |
| 2 | Android, iOS | Attribution page after the first start | Conversion data: `success yes`, `first launch yes`, `af_status` Organic (or Non-organic with a test link). |
| 3 | Android, iOS | Events page: every button | Each says `Ok`. `af_content_view (callback)` says `accepted`. In AppsFlyer (*Events* in the integration test, or raw data): af_level_achieved with af_level 3, af_tutorial_completion, af_content_view, af_purchase 1.99 USD. |
| 4 | Android, iOS | Events page: ad revenue buttons | `Ok`; in AppsFlyer: ad revenue events (needs the ad revenue connector on for the app). |
| 5 | Android, iOS | A real purchase in a game with purchase validation on (ROI360) | `appsflyer_validate_and_log_purchase`'s callback: `success = true`; the demo's fake token gives `success = false` with AppsFlyer's reason, which is expected. |
| 6 | Android, iOS | Uninstall the demo. Open your OneLink with `deep_link_value=level7` in the phone's browser, install the demo from it, open it | Attribution page: deep link `Found`, `deferred yes`, `deep_link_value level7`. Conversion data: Non-organic, your media source. |
| 7 | Android, iOS | With the demo installed and closed, tap the same OneLink (from a notes app or a message, not typed in the browser) | The demo opens; deep link `Found`, `deferred no`, `level7`. Repeat with the demo already running in the background: the listener runs again. |
| 8 | Android, iOS | `yourgame://open?deep_link_value=level3` (URI scheme on) | The demo opens; deep link `Found` (AppsFlyer resolves it only if the link is one of yours; else `NotFound`). |
| 9 | iOS | Fresh install, *Ask for tracking* before start (or `set_att_wait_timeout(30)` then start) | The system prompt with your `iOSTrackingText`. The callback gets Authorized / Denied. With the wait on, the install reaches AppsFlyer only after you answer (or after the timeout). |
| 10 | Android, iOS | Setup page: *GDPR: refused*, then send an event | In AppsFlyer the event carries the consent (DMA) values. *Stop*: events return `Stopped` and nothing reaches AppsFlyer; *Resume*, then *Start again*: events are sent again. |
| 11 | Android | Uninstall token: in a game with Firebase Messaging, pass the FCM token to `appsflyer_set_uninstall_token` | `Ok`; AppsFlyer's uninstall measurement shows the device after an uninstall (takes a day). iOS: the APNs device token as hex, plus `appsflyer_set_use_uninstall_sandbox(true)` for development builds. |
| 12 | HTML5 | Build for HTML5 with `WebDevKey` set, open it (no ad blocker) | Start callback `success`. In the browser's network list: requests to `wa.appsflyersdk.com/events`. `AppsFlyer id` is set after the first answer. Events show up in the brand bundle's PBA data. |
| 13 | All | Desktop (Windows / macOS / Linux) | Every call `NotSupported`, nothing crashes (the autotest checks this). |

## What the autotest already covers

On every platform it runs on: calls before init (`NotInitialized`), argument checks (`InvalidArgument`), every call's
status per platform (`NotSupported` where the SDK has no such feature), and that each callback (start before and
after init, an event's, a validation's, the ATT prompt's outside iOS) runs exactly once. On Android and iOS with
placeholder keys, the start / event callbacks carry AppsFlyer's refusal: that is expected and still counts as "ran
once".
