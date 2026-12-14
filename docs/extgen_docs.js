/**
 * @function_partial appsflyer_is_supported
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial appsflyer_get_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial appsflyer_get_sdk_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial appsflyer_get_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_debug
 * @param {Bool} enabled
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_conversion_data_listener
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_deep_link_listener
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_deep_link_timeout
 * @param {Real} milliseconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_one_link_custom_domains
 * @param {String} domains
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_resolve_deep_link_urls
 * @param {String} domains
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_customer_user_id
 * @param {String} user_id
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_currency_code
 * @param {String} currency
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_additional_data
 * @param {String} data_json
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_sharing_filter_for_partners
 * @param {String} partners
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_min_time_between_sessions
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_disable_advertising_identifiers
 * @param {Bool} disabled
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_consent
 * @param {Real} subject_to_gdpr
 * @param {Real} data_usage
 * @param {Real} ads_personalization
 * @param {Real} ad_storage
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_enable_tcf_data_collection
 * @param {Bool} enabled
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_anonymize_user
 * @param {Bool} enabled
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_stop
 * @param {Bool} stopped
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_is_stopped
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial appsflyer_get_tracking_authorization_status
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_request_tracking_authorization
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_att_wait_timeout
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_disable_skadnetwork
 * @param {Bool} disabled
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_init
 * @param {String} dev_key
 * @param {String} app_id
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_is_initialized
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial appsflyer_start
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_is_started
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial appsflyer_get_appsflyer_id
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial appsflyer_log_event
 * @param {String} name
 * @param {String} values_json
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_log_event_ex
 * @param {String} name
 * @param {String} values_json
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_log_revenue_event
 * @param {String} name
 * @param {Real} revenue
 * @param {String} currency
 * @param {String} values_json
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_log_ad_revenue
 * @param {String} monetization_network
 * @param {Real} mediation_network
 * @param {String} currency
 * @param {Real} revenue
 * @param {String} extra_json
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_validate_and_log_purchase
 * @param {Real} purchase_type
 * @param {String} product_id
 * @param {String} purchase_token
 * @param {String} extra_json
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_uninstall_token
 * @param {String} token
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial appsflyer_set_use_uninstall_sandbox
 * @param {Bool} enabled
 * @returns {Real}
 * @function_end
 */

/**
 * @struct_partial AppsFlyerRequestResult
 * @member {Bool} success
 * @member {Real} error_code
 * @member {String} error_message
 * @struct_end
 */

/**
 * @struct_partial AppsFlyerConversionData
 * @member {Bool} success
 * @member {String} error_message
 * @member {Bool} is_first_launch
 * @member {String} af_status
 * @member {String} media_source
 * @member {String} campaign
 * @member {String} data_json
 * @struct_end
 */

/**
 * @struct_partial AppsFlyerDeepLinkData
 * @member {Real} status
 * @member {String} error_message
 * @member {Bool} is_deferred
 * @member {String} deep_link_value
 * @member {String} media_source
 * @member {String} campaign
 * @member {String} campaign_id
 * @member {String} match_type
 * @member {String} af_sub1
 * @member {String} af_sub2
 * @member {String} af_sub3
 * @member {String} af_sub4
 * @member {String} af_sub5
 * @member {String} data_json
 * @struct_end
 */

/**
 * @struct_partial AppsFlyerValidationResult
 * @member {Bool} success
 * @member {Real} error_code
 * @member {String} error_message
 * @member {String} result_json
 * @struct_end
 */

/**
 * @enum_partial AppsFlyerStatus
 * @member Ok
 * @member NotInitialized
 * @member NotSupported
 * @member InvalidArgument
 * @member AlreadyInitialized
 * @member NoActivity
 * @member Busy
 * @member Stopped
 * @member SdkError
 * @enum_end
 */

/**
 * @enum_partial AppsFlyerDeepLinkStatus
 * @member NotFound
 * @member Found
 * @member Error
 * @enum_end
 */

/**
 * @enum_partial AppsFlyerMediationNetwork
 * @member GoogleAdMob
 * @member IronSource
 * @member ApplovinMax
 * @member Fyber
 * @member Appodeal
 * @member Admost
 * @member Topon
 * @member Tradplus
 * @member Yandex
 * @member Chartboost
 * @member Unity
 * @member ToponPte
 * @member Custom
 * @member DirectMonetization
 * @member GoogleAdManager
 * @member CloudX
 * @enum_end
 */

/**
 * @enum_partial AppsFlyerPurchaseType
 * @member Subscription
 * @member OneTimePurchase
 * @enum_end
 */

/**
 * @enum_partial AppsFlyerConsentValue
 * @member Unknown
 * @member No
 * @member Yes
 * @enum_end
 */

/**
 * @enum_partial AppsFlyerAttStatus
 * @member Unavailable
 * @member NotDetermined
 * @member Restricted
 * @member Denied
 * @member Authorized
 * @enum_end
 */

