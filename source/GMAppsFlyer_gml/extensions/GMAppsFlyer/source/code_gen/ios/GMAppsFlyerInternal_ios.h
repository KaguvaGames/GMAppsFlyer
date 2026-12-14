// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#import <Foundation/Foundation.h>

#include <cstdint>
#include <string_view>
#include <vector>
#include <array>
#include <optional>
#include "core/GMExtWire.h"

namespace gm_consts
{
}


namespace gm_enums
{
    enum class AppsFlyerStatus : std::int32_t
    {
        Ok = 0,
        NotInitialized = -1,
        NotSupported = -2,
        InvalidArgument = -3,
        AlreadyInitialized = -4,
        NoActivity = -5,
        Busy = -6,
        Stopped = -7,
        SdkError = -100
    };

    enum class AppsFlyerDeepLinkStatus : std::int32_t
    {
        NotFound = 0,
        Found = 1,
        Error = 2
    };

    enum class AppsFlyerMediationNetwork : std::int32_t
    {
        GoogleAdMob = 1,
        IronSource = 2,
        ApplovinMax = 3,
        Fyber = 4,
        Appodeal = 5,
        Admost = 6,
        Topon = 7,
        Tradplus = 8,
        Yandex = 9,
        Chartboost = 10,
        Unity = 11,
        ToponPte = 12,
        Custom = 13,
        DirectMonetization = 14,
        GoogleAdManager = 15,
        CloudX = 16
    };

    enum class AppsFlyerPurchaseType : std::int32_t
    {
        Subscription = 0,
        OneTimePurchase = 1
    };

    enum class AppsFlyerConsentValue : std::int32_t
    {
        Unknown = -1,
        No = 0,
        Yes = 1
    };

    enum class AppsFlyerAttStatus : std::int32_t
    {
        Unavailable = -1,
        NotDetermined = 0,
        Restricted = 1,
        Denied = 2,
        Authorized = 3
    };

}


namespace gm_structs
{
    struct AppsFlyerRequestResult;
    struct AppsFlyerConversionData;
    struct AppsFlyerDeepLinkData;
    struct AppsFlyerValidationResult;

    struct AppsFlyerRequestResult
    {
        bool success;
        std::int32_t error_code;
        std::string error_message;
    };

    struct AppsFlyerConversionData
    {
        bool success;
        std::string error_message;
        bool is_first_launch;
        std::string af_status;
        std::string media_source;
        std::string campaign;
        std::string data_json;
    };

    struct AppsFlyerDeepLinkData
    {
        std::int32_t status;
        std::string error_message;
        bool is_deferred;
        std::string deep_link_value;
        std::string media_source;
        std::string campaign;
        std::string campaign_id;
        std::string match_type;
        std::string af_sub1;
        std::string af_sub2;
        std::string af_sub3;
        std::string af_sub4;
        std::string af_sub5;
        std::string data_json;
    };

    struct AppsFlyerValidationResult
    {
        bool success;
        std::int32_t error_code;
        std::string error_message;
        std::string result_json;
    };

}

namespace gm::wire::codec
{
    template<>
    inline void writeValue<gm_structs::AppsFlyerRequestResult>(gm::byteio::IByteWriter& _buf, const gm_structs::AppsFlyerRequestResult& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.success);
        gm::wire::codec::writeValue(_buf, obj.error_code);
        gm::wire::codec::writeValue(_buf, obj.error_message);
    }

    template<>
    inline gm_structs::AppsFlyerRequestResult readValue<gm_structs::AppsFlyerRequestResult>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::AppsFlyerRequestResult obj;
        obj.success = gm::wire::codec::readValue<bool>(_buf);
        obj.error_code = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.error_message = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::AppsFlyerConversionData>(gm::byteio::IByteWriter& _buf, const gm_structs::AppsFlyerConversionData& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.success);
        gm::wire::codec::writeValue(_buf, obj.error_message);
        gm::wire::codec::writeValue(_buf, obj.is_first_launch);
        gm::wire::codec::writeValue(_buf, obj.af_status);
        gm::wire::codec::writeValue(_buf, obj.media_source);
        gm::wire::codec::writeValue(_buf, obj.campaign);
        gm::wire::codec::writeValue(_buf, obj.data_json);
    }

    template<>
    inline gm_structs::AppsFlyerConversionData readValue<gm_structs::AppsFlyerConversionData>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::AppsFlyerConversionData obj;
        obj.success = gm::wire::codec::readValue<bool>(_buf);
        obj.error_message = gm::wire::codec::readValue<std::string>(_buf);
        obj.is_first_launch = gm::wire::codec::readValue<bool>(_buf);
        obj.af_status = gm::wire::codec::readValue<std::string>(_buf);
        obj.media_source = gm::wire::codec::readValue<std::string>(_buf);
        obj.campaign = gm::wire::codec::readValue<std::string>(_buf);
        obj.data_json = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::AppsFlyerDeepLinkData>(gm::byteio::IByteWriter& _buf, const gm_structs::AppsFlyerDeepLinkData& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.status);
        gm::wire::codec::writeValue(_buf, obj.error_message);
        gm::wire::codec::writeValue(_buf, obj.is_deferred);
        gm::wire::codec::writeValue(_buf, obj.deep_link_value);
        gm::wire::codec::writeValue(_buf, obj.media_source);
        gm::wire::codec::writeValue(_buf, obj.campaign);
        gm::wire::codec::writeValue(_buf, obj.campaign_id);
        gm::wire::codec::writeValue(_buf, obj.match_type);
        gm::wire::codec::writeValue(_buf, obj.af_sub1);
        gm::wire::codec::writeValue(_buf, obj.af_sub2);
        gm::wire::codec::writeValue(_buf, obj.af_sub3);
        gm::wire::codec::writeValue(_buf, obj.af_sub4);
        gm::wire::codec::writeValue(_buf, obj.af_sub5);
        gm::wire::codec::writeValue(_buf, obj.data_json);
    }

    template<>
    inline gm_structs::AppsFlyerDeepLinkData readValue<gm_structs::AppsFlyerDeepLinkData>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::AppsFlyerDeepLinkData obj;
        obj.status = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.error_message = gm::wire::codec::readValue<std::string>(_buf);
        obj.is_deferred = gm::wire::codec::readValue<bool>(_buf);
        obj.deep_link_value = gm::wire::codec::readValue<std::string>(_buf);
        obj.media_source = gm::wire::codec::readValue<std::string>(_buf);
        obj.campaign = gm::wire::codec::readValue<std::string>(_buf);
        obj.campaign_id = gm::wire::codec::readValue<std::string>(_buf);
        obj.match_type = gm::wire::codec::readValue<std::string>(_buf);
        obj.af_sub1 = gm::wire::codec::readValue<std::string>(_buf);
        obj.af_sub2 = gm::wire::codec::readValue<std::string>(_buf);
        obj.af_sub3 = gm::wire::codec::readValue<std::string>(_buf);
        obj.af_sub4 = gm::wire::codec::readValue<std::string>(_buf);
        obj.af_sub5 = gm::wire::codec::readValue<std::string>(_buf);
        obj.data_json = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::AppsFlyerValidationResult>(gm::byteio::IByteWriter& _buf, const gm_structs::AppsFlyerValidationResult& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.success);
        gm::wire::codec::writeValue(_buf, obj.error_code);
        gm::wire::codec::writeValue(_buf, obj.error_message);
        gm::wire::codec::writeValue(_buf, obj.result_json);
    }

    template<>
    inline gm_structs::AppsFlyerValidationResult readValue<gm_structs::AppsFlyerValidationResult>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::AppsFlyerValidationResult obj;
        obj.success = gm::wire::codec::readValue<bool>(_buf);
        obj.error_code = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.error_message = gm::wire::codec::readValue<std::string>(_buf);
        obj.result_json = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

}

namespace gm::wire::details
{
    template<>
    struct gm_struct_traits<gm_structs::AppsFlyerRequestResult>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 0;
    };

    template<>
    struct gm_struct_traits<gm_structs::AppsFlyerConversionData>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 1;
    };

    template<>
    struct gm_struct_traits<gm_structs::AppsFlyerDeepLinkData>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 2;
    };

    template<>
    struct gm_struct_traits<gm_structs::AppsFlyerValidationResult>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 3;
    };

}

@protocol GMAppsFlyerInterface <NSObject>
- (bool)appsflyer_is_supported;
- (std::string)appsflyer_get_version;
- (std::string)appsflyer_get_sdk_version;
- (std::string)appsflyer_get_last_error;
- (std::int32_t)appsflyer_set_debug:(bool)enabled;
- (std::int32_t)appsflyer_set_conversion_data_listener:(gm::wire::GMFunction)callback;
- (std::int32_t)appsflyer_set_deep_link_listener:(gm::wire::GMFunction)callback;
- (std::int32_t)appsflyer_set_deep_link_timeout:(double)milliseconds;
- (std::int32_t)appsflyer_set_one_link_custom_domains:(std::string_view)domains;
- (std::int32_t)appsflyer_set_resolve_deep_link_urls:(std::string_view)domains;
- (std::int32_t)appsflyer_set_customer_user_id:(std::string_view)user_id;
- (std::int32_t)appsflyer_set_currency_code:(std::string_view)currency;
- (std::int32_t)appsflyer_set_additional_data:(std::string_view)data_json;
- (std::int32_t)appsflyer_set_sharing_filter_for_partners:(std::string_view)partners;
- (std::int32_t)appsflyer_set_min_time_between_sessions:(std::int32_t)seconds;
- (std::int32_t)appsflyer_set_disable_advertising_identifiers:(bool)disabled;
- (std::int32_t)appsflyer_set_consent:(std::int32_t)subject_to_gdpr data_usage:(std::int32_t)data_usage ads_personalization:(std::int32_t)ads_personalization ad_storage:(std::int32_t)ad_storage;
- (std::int32_t)appsflyer_enable_tcf_data_collection:(bool)enabled;
- (std::int32_t)appsflyer_anonymize_user:(bool)enabled;
- (std::int32_t)appsflyer_stop:(bool)stopped;
- (bool)appsflyer_is_stopped;
- (std::int32_t)appsflyer_get_tracking_authorization_status;
- (std::int32_t)appsflyer_request_tracking_authorization:(gm::wire::GMFunction)callback;
- (std::int32_t)appsflyer_set_att_wait_timeout:(double)seconds;
- (std::int32_t)appsflyer_set_disable_skadnetwork:(bool)disabled;
- (std::int32_t)appsflyer_init:(std::string_view)dev_key app_id:(std::string_view)app_id;
- (bool)appsflyer_is_initialized;
- (std::int32_t)appsflyer_start:(gm::wire::GMFunction)callback;
- (bool)appsflyer_is_started;
- (std::string)appsflyer_get_appsflyer_id;
- (std::int32_t)appsflyer_log_event:(std::string_view)name values_json:(std::string_view)values_json;
- (std::int32_t)appsflyer_log_event_ex:(std::string_view)name values_json:(std::string_view)values_json callback:(gm::wire::GMFunction)callback;
- (std::int32_t)appsflyer_log_revenue_event:(std::string_view)name revenue:(double)revenue currency:(std::string_view)currency values_json:(std::string_view)values_json;
- (std::int32_t)appsflyer_log_ad_revenue:(std::string_view)monetization_network mediation_network:(std::int32_t)mediation_network currency:(std::string_view)currency revenue:(double)revenue extra_json:(std::string_view)extra_json;
- (std::int32_t)appsflyer_validate_and_log_purchase:(std::int32_t)purchase_type product_id:(std::string_view)product_id purchase_token:(std::string_view)purchase_token extra_json:(std::string_view)extra_json callback:(gm::wire::GMFunction)callback;
- (std::int32_t)appsflyer_set_uninstall_token:(std::string_view)token;
- (std::int32_t)appsflyer_set_use_uninstall_sandbox:(bool)enabled;
@end


@interface GMAppsFlyerInternal : NSObject
- (double)__EXT_NATIVE__appsflyer_is_supported;
- (char*)__EXT_NATIVE__appsflyer_get_version;
- (char*)__EXT_NATIVE__appsflyer_get_sdk_version;
- (char*)__EXT_NATIVE__appsflyer_get_last_error;
- (double)__EXT_NATIVE__appsflyer_set_debug:(double)enabled;
- (double)__EXT_NATIVE__appsflyer_set_conversion_data_listener:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_set_deep_link_listener:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_set_deep_link_timeout:(double)milliseconds;
- (double)__EXT_NATIVE__appsflyer_set_one_link_custom_domains:(char*)domains;
- (double)__EXT_NATIVE__appsflyer_set_resolve_deep_link_urls:(char*)domains;
- (double)__EXT_NATIVE__appsflyer_set_customer_user_id:(char*)user_id;
- (double)__EXT_NATIVE__appsflyer_set_currency_code:(char*)currency;
- (double)__EXT_NATIVE__appsflyer_set_additional_data:(char*)data_json;
- (double)__EXT_NATIVE__appsflyer_set_sharing_filter_for_partners:(char*)partners;
- (double)__EXT_NATIVE__appsflyer_set_min_time_between_sessions:(double)seconds;
- (double)__EXT_NATIVE__appsflyer_set_disable_advertising_identifiers:(double)disabled;
- (double)__EXT_NATIVE__appsflyer_set_consent:(double)subject_to_gdpr arg1:(double)data_usage arg2:(double)ads_personalization arg3:(double)ad_storage;
- (double)__EXT_NATIVE__appsflyer_enable_tcf_data_collection:(double)enabled;
- (double)__EXT_NATIVE__appsflyer_anonymize_user:(double)enabled;
- (double)__EXT_NATIVE__appsflyer_stop:(double)stopped;
- (double)__EXT_NATIVE__appsflyer_is_stopped;
- (double)__EXT_NATIVE__appsflyer_get_tracking_authorization_status;
- (double)__EXT_NATIVE__appsflyer_request_tracking_authorization:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_set_att_wait_timeout:(double)seconds;
- (double)__EXT_NATIVE__appsflyer_set_disable_skadnetwork:(double)disabled;
- (double)__EXT_NATIVE__appsflyer_init:(char*)dev_key arg1:(char*)app_id;
- (double)__EXT_NATIVE__appsflyer_is_initialized;
- (double)__EXT_NATIVE__appsflyer_start:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_is_started;
- (char*)__EXT_NATIVE__appsflyer_get_appsflyer_id;
- (double)__EXT_NATIVE__appsflyer_log_event:(char*)name arg1:(char*)values_json;
- (double)__EXT_NATIVE__appsflyer_log_event_ex:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_log_revenue_event:(char*)name arg1:(double)revenue arg2:(char*)currency arg3:(char*)values_json;
- (double)__EXT_NATIVE__appsflyer_log_ad_revenue:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_validate_and_log_purchase:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__appsflyer_set_uninstall_token:(char*)token;
- (double)__EXT_NATIVE__appsflyer_set_use_uninstall_sandbox:(double)enabled;
- (double)__EXT_NATIVE__GMAppsFlyer_invocation_handler:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
@end


