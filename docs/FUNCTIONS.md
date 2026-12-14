# GMAppsFlyer function reference

Generated from `spec.gmidl` by `tools/gen_reference.py`: edit the spec, not this file.
Every function returns an `AppsFlyerStatus` (`Ok` = 0) unless it says otherwise;
`appsflyer_get_last_error()` explains the last result that was not `Ok`. Which platform supports what:
[README](../README.md#platform-support).

## Enums

### `AppsFlyerStatus`

The same numbers as GMAdjust's AdjustStatus, so a game can switch between the two.

| Member | Value | Notes |
|---|---|---|
| `AppsFlyerStatus.Ok` | 0 |  |
| `AppsFlyerStatus.NotInitialized` | -1 | the call needs appsflyer_init first |
| `AppsFlyerStatus.NotSupported` | -2 | this platform has no such feature (see the table in the README) |
| `AppsFlyerStatus.InvalidArgument` | -3 | an empty dev key / event name, bad JSON, a value out of range |
| `AppsFlyerStatus.AlreadyInitialized` | -4 | a second appsflyer_init, or a setting that only works before appsflyer_init |
| `AppsFlyerStatus.NoActivity` | -5 | Android: the game's activity is gone |
| `AppsFlyerStatus.Busy` | -6 | the same request is still running (appsflyer_start, the tracking prompt) |
| `AppsFlyerStatus.Stopped` | -7 | appsflyer_stop(true) is on: the SDK sends nothing |
| `AppsFlyerStatus.SdkError` | -100 | the SDK threw or is missing (see appsflyer_get_last_error) |

### `AppsFlyerDeepLinkStatus`

Values of AppsFlyerDeepLinkData.status

| Member | Value | Notes |
|---|---|---|
| `AppsFlyerDeepLinkStatus.NotFound` | 0 | no deep link for this launch (also: no deferred deep link for this install) |
| `AppsFlyerDeepLinkStatus.Found` | 1 | deep_link_value and the other fields are set |
| `AppsFlyerDeepLinkStatus.Error` | 2 | the lookup failed: error_message says why (timeout, network...) |

### `AppsFlyerMediationNetwork`

The mediation platform that served an ad (AppsFlyer's ad revenue connector). Use Custom for your own mediation and DirectMonetization when the ad network was called directly.

| Member | Value | Notes |
|---|---|---|
| `AppsFlyerMediationNetwork.GoogleAdMob` | 1 |  |
| `AppsFlyerMediationNetwork.IronSource` | 2 |  |
| `AppsFlyerMediationNetwork.ApplovinMax` | 3 |  |
| `AppsFlyerMediationNetwork.Fyber` | 4 |  |
| `AppsFlyerMediationNetwork.Appodeal` | 5 |  |
| `AppsFlyerMediationNetwork.Admost` | 6 |  |
| `AppsFlyerMediationNetwork.Topon` | 7 |  |
| `AppsFlyerMediationNetwork.Tradplus` | 8 |  |
| `AppsFlyerMediationNetwork.Yandex` | 9 |  |
| `AppsFlyerMediationNetwork.Chartboost` | 10 |  |
| `AppsFlyerMediationNetwork.Unity` | 11 |  |
| `AppsFlyerMediationNetwork.ToponPte` | 12 |  |
| `AppsFlyerMediationNetwork.Custom` | 13 |  |
| `AppsFlyerMediationNetwork.DirectMonetization` | 14 |  |
| `AppsFlyerMediationNetwork.GoogleAdManager` | 15 |  |
| `AppsFlyerMediationNetwork.CloudX` | 16 |  |

### `AppsFlyerPurchaseType`

| Member | Value | Notes |
|---|---|---|
| `AppsFlyerPurchaseType.Subscription` | 0 |  |
| `AppsFlyerPurchaseType.OneTimePurchase` | 1 |  |

### `AppsFlyerConsentValue`

A consent answer for appsflyer_set_consent. Unknown = not asked / not known (the field is left out).

| Member | Value | Notes |
|---|---|---|
| `AppsFlyerConsentValue.Unknown` | -1 |  |
| `AppsFlyerConsentValue.No` | 0 |  |
| `AppsFlyerConsentValue.Yes` | 1 |  |

### `AppsFlyerAttStatus`

iOS App Tracking Transparency status (ATTrackingManager.AuthorizationStatus). Unavailable on other platforms.

| Member | Value | Notes |
|---|---|---|
| `AppsFlyerAttStatus.Unavailable` | -1 |  |
| `AppsFlyerAttStatus.NotDetermined` | 0 |  |
| `AppsFlyerAttStatus.Restricted` | 1 |  |
| `AppsFlyerAttStatus.Denied` | 2 |  |
| `AppsFlyerAttStatus.Authorized` | 3 |  |

## Callback payloads

## Information and diagnostics (any time)

### `appsflyer_is_supported()`

true where an AppsFlyer SDK exists (Android, iOS, HTML5); false on Windows, macOS and Linux

Returns: Bool.

### `appsflyer_get_version()`

"GMAppsFlyer 1.0.0 / android 7.0.4" (the extension and this platform's AppsFlyer SDK)

Returns: String.

### `appsflyer_get_sdk_version()`

The AppsFlyer SDK's own version ("7.0.4"), "" where there is none

Returns: String.

### `appsflyer_get_last_error()`

The message of the last call that did not return Ok ("" if none yet)

Returns: String.

### `appsflyer_set_debug(enabled)`

The SDK's debug log (logcat, the Xcode console, the browser console). Never in a release build.

Arguments: `enabled` (Bool).
Returns: `AppsFlyerStatus`.

## Callbacks (before or after appsflyer_init)

### `appsflyer_set_conversion_data_listener(callback)`

callback(data : AppsFlyerConversionData): the install attribution, once per launch after appsflyer_start. Replaces the previous callback. Data that arrived before the callback was set is handed over at once.

Arguments: `callback` (Function).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_deep_link_listener(callback)`

callback(data : AppsFlyerDeepLinkData): every deep link (direct and deferred). Same rules as above. Android and iOS (HTML5: NotSupported).

Arguments: `callback` (Function).
Returns: `AppsFlyerStatus`.

## Settings (before appsflyer_init or appsflyer_start, as noted)

### `appsflyer_set_deep_link_timeout(milliseconds)`

How long the SDK waits for a deferred deep link before giving NotFound, in milliseconds (SDK default 3000). Before appsflyer_start. Android and iOS.

Arguments: `milliseconds` (Real).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_one_link_custom_domains(domains)`

Your branded OneLink domains ("click.mygame.com,go.mygame.com"). Before appsflyer_start. Android and iOS.

Arguments: `domains` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_resolve_deep_link_urls(domains)`

Domains that wrap a OneLink in another link (email click recording...). Before appsflyer_start. Android and iOS.

Arguments: `domains` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_customer_user_id(user_id)`

Your own id for the player (an account id). Sent with every event from then on. "" clears it. Any time; set it before appsflyer_start to have it on the install too.

Arguments: `user_id` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_currency_code(currency)`

The default currency of revenue events without af_currency (ISO 4217: "USD"). Android and iOS.

Arguments: `currency` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_additional_data(data_json)`

Custom data sent with the install and sessions (shown in raw data reports): a JSON object as text. Android and iOS.

Arguments: `data_json` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_sharing_filter_for_partners(partners)`

Stops sharing events with these partners ("googleadwords_int,facebook_int"; "all" for every partner); "" clears the filter. Android and iOS.

Arguments: `partners` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_min_time_between_sessions(seconds)`

Seconds between two launches for them to count as two sessions (SDK default 5). Android and iOS.

Arguments: `seconds` (Real).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_disable_advertising_identifiers(disabled)`

Stops the SDK from reading the advertising id (Android GAID / iOS IDFA). Before appsflyer_start. Android and iOS.

Arguments: `disabled` (Bool).
Returns: `AppsFlyerStatus`.

## Consent and privacy

### `appsflyer_set_consent(subject_to_gdpr, data_usage, ads_personalization, ad_storage)`

DMA / GDPR consent for this launch (the SDK does not remember it: call it on every launch, before appsflyer_start, and again when the player changes their answer). Each value is an AppsFlyerConsentValue: subject_to_gdpr: is the player in the EEA / UK? Yes, No or Unknown. data_usage, ads_personalization, ad_storage: the player's answers (Unknown when not asked). Android and iOS.

Arguments: `subject_to_gdpr` (Real), `data_usage` (Real), `ads_personalization` (Real), `ad_storage` (Real).
Returns: `AppsFlyerStatus`.

### `appsflyer_enable_tcf_data_collection(enabled)`

true: the SDK reads the IAB TCF v2 consent string a CMP saved on the device (IABTCF_* keys) and sends it. Before appsflyer_start. Android and iOS.

Arguments: `enabled` (Bool).
Returns: `AppsFlyerStatus`.

### `appsflyer_anonymize_user(enabled)`

true: AppsFlyer still counts the player but without any device ids (opt-out of attribution). Any time. Android and iOS.

Arguments: `enabled` (Bool).
Returns: `AppsFlyerStatus`.

### `appsflyer_stop(stopped)`

true: the SDK stops sending anything (full opt-out); false: it may send again (call appsflyer_start again then). Any time after appsflyer_init. HTML5: disables / enables the Web SDK's measurement.

Arguments: `stopped` (Bool).
Returns: `AppsFlyerStatus`.

### `appsflyer_is_stopped()`

true while appsflyer_stop(true) is on

Returns: Bool.

## iOS: App Tracking Transparency and SKAdNetwork

### `appsflyer_get_tracking_authorization_status()`

The current ATT status (AppsFlyerAttStatus). Android, HTML5, desktop: Unavailable (-1).

Returns: `AppsFlyerStatus`.

### `appsflyer_request_tracking_authorization(callback)`

Shows Apple's tracking prompt (once per install; later calls answer at once with the saved status). callback(status : AppsFlyerAttStatus). Needs the NSUserTrackingUsageDescription text (extension option). Elsewhere: returns NotSupported and calls back with Unavailable.

Arguments: `callback` (Function).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_att_wait_timeout(seconds)`

iOS: appsflyer_start waits up to this many seconds while the ATT status is NotDetermined, so the install can carry the IDFA when the player allows tracking (show the prompt with appsflyer_request_tracking_authorization meanwhile). 0 = no wait (default). AppsFlyer suggests 60. Before appsflyer_start. Elsewhere NotSupported.

Arguments: `seconds` (Real).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_disable_skadnetwork(disabled)`

iOS: true stops the SDK from updating SKAdNetwork conversion values (when another SDK or your own code does it). Before appsflyer_start. Elsewhere NotSupported.

Arguments: `disabled` (Bool).
Returns: `AppsFlyerStatus`.

## Start

### `appsflyer_init(dev_key, app_id)`

Sets up the SDK with your keys. dev_key: AppsFlyer dashboard > App settings > Dev key (HTML5: the Web dev key of your brand bundle). app_id: iOS only, the numeric Apple id of the app ("123456789", no "id"); Android and HTML5 ignore it. "" takes the value from the extension options. Sends nothing yet.

Arguments: `dev_key` (String), `app_id` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_is_initialized()`

true after a successful appsflyer_init

Returns: Bool.

### `appsflyer_start(callback)`

Sends the install or the session. callback(result : AppsFlyerRequestResult) once the request is answered (or failed). Call it once per launch: the extension starts a new session by itself each time the game comes back to the front. A second call in the same session sends nothing and gives the session's answer again. Returns Busy while a start is running, NotInitialized, Stopped.

Arguments: `callback` (Function).
Returns: `AppsFlyerStatus`.

### `appsflyer_is_started()`

true after appsflyer_start was called (whatever its answer)

Returns: Bool.

### `appsflyer_get_appsflyer_id()`

The AppsFlyer id of this install ("1702938475123-1234567890123456789"; HTML5: the web user id). "" before appsflyer_init or when not known yet.

Returns: String.

## In-app events (after appsflyer_init)

### `appsflyer_log_event(name, values_json)`

Logs an in-app event: name is one of AppsFlyer's ("af_level_achieved", "af_purchase", "af_tutorial_completion") or your own (at most 45 characters). values_json: the event's values, "" for none. The SDK sends it in the background (and keeps it until it can).

Arguments: `name` (String), `values_json` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_log_event_ex(name, values_json, callback)`

The same, with callback(result : AppsFlyerRequestResult) when AppsFlyer answered. Android and iOS; HTML5 calls back with success as soon as the Web SDK took the event.

Arguments: `name` (String), `values_json` (String), `callback` (Function).
Returns: `AppsFlyerStatus`.

### `appsflyer_log_revenue_event(name, revenue, currency, values_json)`

An event with revenue: adds af_revenue (revenue, a number) and af_currency (ISO 4217, "USD") to values_json. For a store purchase, prefer appsflyer_validate_and_log_purchase (it checks the receipt).

Arguments: `name` (String), `revenue` (Real), `currency` (String), `values_json` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_log_ad_revenue(monetization_network, mediation_network, currency, revenue, extra_json)`

Ad revenue (AppsFlyer's ad revenue connector, the af_ad_revenue event): one call per ad impression, with the revenue your mediation reported (AdMob's paid event, AppLovin MAX's revenue callback...). monetization_network: the ad network that showed the ad ("googleadmob", "applovin", "unityads"...) mediation_network: AppsFlyerMediationNetwork currency: ISO 4217 ("USD"); revenue: the impression's value in that currency (not micros) extra_json: "" or a JSON object, e.g. { country: "US", ad_unit: "...", ad_type: "rewarded", placement: "shop" } Android and iOS.

Arguments: `monetization_network` (String), `mediation_network` (Real), `currency` (String), `revenue` (Real), `extra_json` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_validate_and_log_purchase(purchase_type, product_id, purchase_token, extra_json, callback)`

Validates a store purchase with AppsFlyer (purchase validation V2 / ROI360) and logs it as revenue when it is valid. callback(result : AppsFlyerValidationResult). Android: purchase_token = Purchase.getPurchaseToken() from Google Play Billing; product_id = the product id. iOS: purchase_token = the StoreKit transaction id; product_id = the product id. extra_json: "" or extra values for the logged event. Android and iOS. Needs AppsFlyer's purchase validation enabled for the app in the dashboard.

Arguments: `purchase_type` (Real), `product_id` (String), `purchase_token` (String), `extra_json` (String), `callback` (Function).
Returns: `AppsFlyerStatus`.

## Uninstall measurement

### `appsflyer_set_uninstall_token(token)`

The push token AppsFlyer uses to detect uninstalls (silent pushes). Android: the Firebase Cloud Messaging registration token. iOS: the APNs device token as hex text ("a1b2c3...", 64 characters or more). Get it from your push notification extension. After appsflyer_init. Android and iOS.

Arguments: `token` (String).
Returns: `AppsFlyerStatus`.

### `appsflyer_set_use_uninstall_sandbox(enabled)`

iOS: true for development builds (APNs sandbox) when testing uninstall measurement. Elsewhere NotSupported.

Arguments: `enabled` (Bool).
Returns: `AppsFlyerStatus`.
