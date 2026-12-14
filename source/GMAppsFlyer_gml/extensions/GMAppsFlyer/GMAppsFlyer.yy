{
  "$GMExtension": "",
  "%Name": "GMAppsFlyer",
  "androidactivityinject": null,
  "androidclassname": "GMAppsFlyer",
  "androidcodeinjection": "<YYAndroidGradleDependencies>\n    implementation 'com.appsflyer:af-android-sdk:7.0.4'\n    implementation 'com.android.installreferrer:installreferrer:2.2'\n</YYAndroidGradleDependencies>\n<YYAndroidManifestActivityInject>\n<toExpand condition='${YYEXTOPT_GMAppsFlyer_EnableAppLinks}'>\n            <intent-filter android:autoVerify=\"true\">\n                <action android:name=\"android.intent.action.VIEW\" />\n                <category android:name=\"android.intent.category.DEFAULT\" />\n                <category android:name=\"android.intent.category.BROWSABLE\" />\n                <data android:scheme=\"https\" android:host=\"${YYEXTOPT_GMAppsFlyer_OneLinkHost}\" android:pathPrefix=\"${YYEXTOPT_GMAppsFlyer_OneLinkPathPrefix}\" />\n            </intent-filter>\n</toExpand>\n<toExpand condition='${YYEXTOPT_GMAppsFlyer_EnableUriScheme}'>\n            <intent-filter>\n                <action android:name=\"android.intent.action.VIEW\" />\n                <category android:name=\"android.intent.category.DEFAULT\" />\n                <category android:name=\"android.intent.category.BROWSABLE\" />\n                <data android:scheme=\"${YYEXTOPT_GMAppsFlyer_UriScheme}\" />\n            </intent-filter>\n</toExpand>\n</YYAndroidManifestActivityInject>\n",
  "androidinject": null,
  "androidmanifestinject": null,
  "androidPermissions": [
    "android.permission.INTERNET",
    "android.permission.ACCESS_NETWORK_STATE",
    "com.google.android.gms.permission.AD_ID"
  ],
  "androidProps": true,
  "androidsourcedir": "",
  "author": "",
  "classname": "GMAppsFlyer",
  "copyToTargets": -1,
  "description": "AppsFlyer mobile attribution for GameMaker (Android SDK 7.0.4, iOS SDK 7.1.0, Web SDK PBA)",
  "exportToGame": true,
  "extensionVersion": "1.0.0",
  "files": [
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 3035426181059969230,
      "filename": "GMAppsFlyer.ext",
      "final": "",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_supported",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_is_supported",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_is_supported",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__appsflyer_get_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_sdk_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__appsflyer_get_sdk_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_get_sdk_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__appsflyer_get_last_error",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_get_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_debug",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_debug",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_debug",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_set_conversion_data_listener",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_conversion_data_listener",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_set_conversion_data_listener",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_set_deep_link_listener",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_deep_link_listener",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_set_deep_link_listener",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_deep_link_timeout",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} milliseconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_deep_link_timeout",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_deep_link_timeout",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_one_link_custom_domains",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} domains\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_one_link_custom_domains",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_one_link_custom_domains",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_resolve_deep_link_urls",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} domains\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_resolve_deep_link_urls",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_resolve_deep_link_urls",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_customer_user_id",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} user_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_customer_user_id",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_customer_user_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_currency_code",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} currency\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_currency_code",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_currency_code",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_additional_data",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} data_json\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_additional_data",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_additional_data",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_sharing_filter_for_partners",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} partners\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_sharing_filter_for_partners",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_sharing_filter_for_partners",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_min_time_between_sessions",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_min_time_between_sessions",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_min_time_between_sessions",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_disable_advertising_identifiers",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} disabled\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_disable_advertising_identifiers",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_disable_advertising_identifiers",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_consent",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} subject_to_gdpr\n@param {Real} data_usage\n@param {Real} ads_personalization\n@param {Real} ad_storage\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_consent",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_consent",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_enable_tcf_data_collection",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_enable_tcf_data_collection",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_enable_tcf_data_collection",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_anonymize_user",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_anonymize_user",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_anonymize_user",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_stop",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} stopped\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_stop",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_stopped",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_is_stopped",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_is_stopped",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_tracking_authorization_status",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_get_tracking_authorization_status",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_get_tracking_authorization_status",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_request_tracking_authorization",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_request_tracking_authorization",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_request_tracking_authorization",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_att_wait_timeout",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_att_wait_timeout",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_att_wait_timeout",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_disable_skadnetwork",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} disabled\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_disable_skadnetwork",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_disable_skadnetwork",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_init",
          "argCount": 2,
          "args": [
            1,
            1
          ],
          "documentation": "@param {String} dev_key\n@param {String} app_id\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_init",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_init",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_initialized",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_is_initialized",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_is_initialized",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_start",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_start",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_start",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_started",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_is_started",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_is_started",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_appsflyer_id",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__appsflyer_get_appsflyer_id",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_get_appsflyer_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_log_event",
          "argCount": 2,
          "args": [
            1,
            1
          ],
          "documentation": "@param {String} name\n@param {String} values_json\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_log_event",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_log_event",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_log_event_ex",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_log_event_ex",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_log_event_ex",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_log_revenue_event",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            1
          ],
          "documentation": "@param {String} name\n@param {Real} revenue\n@param {String} currency\n@param {String} values_json\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_log_revenue_event",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_log_revenue_event",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_log_ad_revenue",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_log_ad_revenue",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_log_ad_revenue",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_validate_and_log_purchase",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_validate_and_log_purchase",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__appsflyer_validate_and_log_purchase",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_uninstall_token",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} token\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_uninstall_token",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_uninstall_token",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_use_uninstall_sandbox",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "__EXT_NATIVE__appsflyer_set_use_uninstall_sandbox",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "appsflyer_set_use_uninstall_sandbox",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMAppsFlyer_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMAppsFlyer_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMAppsFlyer_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 4,
      "name": "",
      "origname": "",
      "ProxyFiles": [
        {
          "$GMProxyFile": "",
          "%Name": "GMAppsFlyer.dll",
          "name": "GMAppsFlyer.dll",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 6
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMAppsFlyer.dylib",
          "name": "libGMAppsFlyer.dylib",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 1
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMAppsFlyer.so",
          "name": "libGMAppsFlyer.so",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 7
        }
      ],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    },
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 32,
      "filename": "GMAppsFlyer.js",
      "final": "",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_supported",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "gmaf_js_appsflyer_is_supported",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_is_supported",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "gmaf_js_appsflyer_get_version",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_sdk_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "gmaf_js_appsflyer_get_sdk_version",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_get_sdk_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "gmaf_js_appsflyer_get_last_error",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_get_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_debug",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_debug",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_debug",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_set_conversion_data_listener",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_conversion_data_listener",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_set_conversion_data_listener",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_set_deep_link_listener",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_deep_link_listener",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_set_deep_link_listener",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_deep_link_timeout",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} milliseconds\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_deep_link_timeout",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_deep_link_timeout",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_one_link_custom_domains",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} domains\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_one_link_custom_domains",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_one_link_custom_domains",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_resolve_deep_link_urls",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} domains\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_resolve_deep_link_urls",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_resolve_deep_link_urls",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_customer_user_id",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} user_id\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_customer_user_id",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_customer_user_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_currency_code",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} currency\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_currency_code",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_currency_code",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_additional_data",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} data_json\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_additional_data",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_additional_data",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_sharing_filter_for_partners",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} partners\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_sharing_filter_for_partners",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_sharing_filter_for_partners",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_min_time_between_sessions",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} seconds\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_min_time_between_sessions",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_min_time_between_sessions",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_disable_advertising_identifiers",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} disabled\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_disable_advertising_identifiers",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_disable_advertising_identifiers",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_consent",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} subject_to_gdpr\n@param {Real} data_usage\n@param {Real} ads_personalization\n@param {Real} ad_storage\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_consent",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_consent",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_enable_tcf_data_collection",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_enable_tcf_data_collection",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_enable_tcf_data_collection",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_anonymize_user",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_anonymize_user",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_anonymize_user",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_stop",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} stopped\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_stop",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_stopped",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "gmaf_js_appsflyer_is_stopped",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_is_stopped",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_tracking_authorization_status",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "gmaf_js_appsflyer_get_tracking_authorization_status",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_get_tracking_authorization_status",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_request_tracking_authorization",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_request_tracking_authorization",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_request_tracking_authorization",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_att_wait_timeout",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} seconds\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_att_wait_timeout",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_att_wait_timeout",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_disable_skadnetwork",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} disabled\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_disable_skadnetwork",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_disable_skadnetwork",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_init",
          "argCount": 2,
          "args": [
            1,
            1
          ],
          "documentation": "@param {String} dev_key\n@param {String} app_id\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_init",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_init",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_initialized",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "gmaf_js_appsflyer_is_initialized",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_is_initialized",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_start",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_start",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_start",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_is_started",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "gmaf_js_appsflyer_is_started",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_is_started",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_get_appsflyer_id",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "gmaf_js_appsflyer_get_appsflyer_id",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_get_appsflyer_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_log_event",
          "argCount": 2,
          "args": [
            1,
            1
          ],
          "documentation": "@param {String} name\n@param {String} values_json\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_log_event",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_log_event",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_log_event_ex",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_log_event_ex",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_log_event_ex",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_log_revenue_event",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            1
          ],
          "documentation": "@param {String} name\n@param {Real} revenue\n@param {String} currency\n@param {String} values_json\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_log_revenue_event",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_log_revenue_event",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_log_ad_revenue",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_log_ad_revenue",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_log_ad_revenue",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__appsflyer_validate_and_log_purchase",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_validate_and_log_purchase",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__appsflyer_validate_and_log_purchase",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_uninstall_token",
          "argCount": 1,
          "args": [
            1
          ],
          "documentation": "@param {String} token\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_uninstall_token",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_uninstall_token",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "appsflyer_set_use_uninstall_sandbox",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} enabled\n@returns {Real}",
          "externalName": "gmaf_js_appsflyer_set_use_uninstall_sandbox",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "appsflyer_set_use_uninstall_sandbox",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMAppsFlyer_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "gmaf_js_GMAppsFlyer_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__GMAppsFlyer_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 5,
      "name": "",
      "origname": "",
      "ProxyFiles": [],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    }
  ],
  "gradleinject": null,
  "hasConvertedCodeInjection": true,
  "helpfile": "",
  "HTML5CodeInjection": "",
  "html5Props": true,
  "IncludedResources": [],
  "installdir": "",
  "iosCocoaPodDependencies": "",
  "iosCocoaPods": "",
  "ioscodeinjection": "<YYIosPlist>\n<key>NSUserTrackingUsageDescription</key>\n<string>${YYEXTOPT_GMAppsFlyer_iOSTrackingText}</string>\n<toExpand condition='${YYEXTOPT_GMAppsFlyer_EnableUriScheme}'>\n<key>CFBundleURLTypes</key>\n<array>\n    <dict>\n        <key>CFBundleURLName</key>\n        <string>${YYEXTOPT_GMAppsFlyer_UriScheme}</string>\n        <key>CFBundleURLSchemes</key>\n        <array>\n            <string>${YYEXTOPT_GMAppsFlyer_UriScheme}</string>\n        </array>\n    </dict>\n</array>\n</toExpand>\n</YYIosPlist>\n<YYIosEntitlements>\n<toExpand condition='${YYEXTOPT_GMAppsFlyer_EnableAppLinks}'>\n<key>com.apple.developer.associated-domains</key>\n<array>\n    <string>applinks:${YYEXTOPT_GMAppsFlyer_OneLinkHost}</string>\n</array>\n</toExpand>\n</YYIosEntitlements>\n",
  "iosdelegatename": "",
  "iosplistinject": "",
  "iosProps": true,
  "iosSystemFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "AdSupport.framework",
      "embed": 0,
      "name": "AdSupport.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "AppTrackingTransparency.framework",
      "embed": 0,
      "name": "AppTrackingTransparency.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": true
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "AdServices.framework",
      "embed": 0,
      "name": "AdServices.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": true
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "StoreKit.framework",
      "embed": 0,
      "name": "StoreKit.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "Security.framework",
      "embed": 0,
      "name": "Security.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "SystemConfiguration.framework",
      "embed": 0,
      "name": "SystemConfiguration.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "iosThirdPartyFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "GMAppsFlyer.xcframework",
      "embed": 0,
      "name": "GMAppsFlyer.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "AppsFlyerLib.xcframework",
      "embed": 0,
      "name": "AppsFlyerLib.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "license": "MIT",
  "maccompilerflags": "",
  "maclinkerflags": "\"-ObjC\", \"-L$(TOOLCHAIN_DIR)/usr/lib/swift/$(PLATFORM_NAME)\", \"-L$(SDKROOT)/usr/lib/swift\"",
  "macsourcedir": "",
  "name": "GMAppsFlyer",
  "options": [
    {
      "$GMExtensionOption": "",
      "%Name": "__label_keys",
      "defaultValue": "KEYS (leave empty in a public repository; appsflyer_init can take them instead)",
      "description": "",
      "displayName": "",
      "exportToINI": false,
      "extensionId": null,
      "guid": "9da88a3b-bb4d-40b7-917c-6c4c95b39371",
      "hidden": false,
      "listItems": [],
      "name": "__label_keys",
      "optType": 5,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "DevKey",
      "defaultValue": "",
      "description": "AppsFlyer dashboard > App settings > Dev key (Android and iOS). Used when appsflyer_init gets \"\".",
      "displayName": "Dev key",
      "exportToINI": false,
      "extensionId": null,
      "guid": "b801525e-06b3-407b-99cd-3c86a06ecb21",
      "hidden": false,
      "listItems": [],
      "name": "DevKey",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "iOSAppId",
      "defaultValue": "",
      "description": "The numeric App Store id of the iOS app (\"123456789\"). Used when appsflyer_init gets \"\".",
      "displayName": "iOS Apple app id",
      "exportToINI": false,
      "extensionId": null,
      "guid": "1d3a9dbd-e44b-4442-8f47-1793579c3945",
      "hidden": false,
      "listItems": [],
      "name": "iOSAppId",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "WebDevKey",
      "defaultValue": "",
      "description": "The Web dev key of your AppsFlyer brand bundle (PBA). HTML5 only.",
      "displayName": "Web dev key (HTML5)",
      "exportToINI": false,
      "extensionId": null,
      "guid": "c8ad3d2b-53c1-4504-8a5f-f15e962d2243",
      "hidden": false,
      "listItems": [],
      "name": "WebDevKey",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "__label_ios",
      "defaultValue": "iOS",
      "description": "",
      "displayName": "",
      "exportToINI": false,
      "extensionId": null,
      "guid": "19f979a5-0092-43dc-b336-f31745cdbb77",
      "hidden": false,
      "listItems": [],
      "name": "__label_ios",
      "optType": 5,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "iOSTrackingText",
      "defaultValue": "Your data will be used to measure which ads brought you to this game.",
      "description": "NSUserTrackingUsageDescription: the text of Apple's tracking prompt (appsflyer_request_att).",
      "displayName": "ATT prompt text",
      "exportToINI": false,
      "extensionId": null,
      "guid": "e51b4c09-c411-4740-b07b-796e5be1f550",
      "hidden": false,
      "listItems": [],
      "name": "iOSTrackingText",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "__label_links",
      "defaultValue": "DEEP LINKS (OneLink)",
      "description": "",
      "displayName": "",
      "exportToINI": false,
      "extensionId": null,
      "guid": "d8373ac3-7dc6-40da-b727-a942a6a3ccce",
      "hidden": false,
      "listItems": [],
      "name": "__label_links",
      "optType": 5,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "EnableAppLinks",
      "defaultValue": "False",
      "description": "Adds the Android App Links intent filter and the iOS associated domain for OneLinkHost.",
      "displayName": "Enable OneLink app links",
      "exportToINI": false,
      "extensionId": null,
      "guid": "4b90f04c-325b-40c0-b5a4-3a85133db042",
      "hidden": false,
      "listItems": [],
      "name": "EnableAppLinks",
      "optType": 0,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "OneLinkHost",
      "defaultValue": "yourgame.onelink.me",
      "description": "Your OneLink domain (or a branded one): yourgame.onelink.me",
      "displayName": "OneLink host",
      "exportToINI": false,
      "extensionId": null,
      "guid": "81709525-1c74-4be4-99f3-459c52b49e58",
      "hidden": false,
      "listItems": [],
      "name": "OneLinkHost",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "OneLinkPathPrefix",
      "defaultValue": "/abcd",
      "description": "The OneLink template id with a slash: /abcd",
      "displayName": "OneLink path prefix (Android)",
      "exportToINI": false,
      "extensionId": null,
      "guid": "eb216b46-2786-4945-8a9e-0c9551c274ea",
      "hidden": false,
      "listItems": [],
      "name": "OneLinkPathPrefix",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "EnableUriScheme",
      "defaultValue": "False",
      "description": "Adds a custom URI scheme (UriScheme://) on Android and iOS.",
      "displayName": "Enable URI scheme",
      "exportToINI": false,
      "extensionId": null,
      "guid": "a80f4dd5-7229-42fe-bfdf-3a96f3a89d9c",
      "hidden": false,
      "listItems": [],
      "name": "EnableUriScheme",
      "optType": 0,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "UriScheme",
      "defaultValue": "yourgame",
      "description": "Lower-case scheme without ://",
      "displayName": "URI scheme",
      "exportToINI": false,
      "extensionId": null,
      "guid": "3028d00b-44a2-4e4b-abe4-518f1860cdec",
      "hidden": false,
      "listItems": [],
      "name": "UriScheme",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    }
  ],
  "optionsFile": "options.json",
  "packageId": "",
  "parent": {
    "name": "GMAppsFlyer",
    "path": "folders/GMAppsFlyer.yy"
  },
  "productId": "",
  "resourceType": "GMExtension",
  "resourceVersion": "2.0",
  "sourcedir": "",
  "supportedTargets": -1,
  "tvosclassname": null,
  "tvosCocoaPodDependencies": "",
  "tvosCocoaPods": "",
  "tvoscodeinjection": "",
  "tvosdelegatename": null,
  "tvosmaccompilerflags": "",
  "tvosmaclinkerflags": "",
  "tvosplistinject": null,
  "tvosProps": false,
  "tvosSystemFrameworkEntries": [],
  "tvosThirdPartyFrameworkEntries": []
}