// ##### extgen :: Auto-generated file do not edit!! #####

#include "GMAppsFlyerInternal_native.h"
#include "GMAppsFlyerInternal_exports.h"

using namespace gm_structs;
using namespace gm::wire::codec;

static gm::runtime::DispatchQueue __dispatch_queue;

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMAppsFlyer_invocation_handler(char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferWriter __bw{ __ret_buffer, static_cast<size_t>(__ret_buffer_length) };
    return __dispatch_queue.fetch(__bw);
}

GMEXPORT double __EXT_NATIVE__appsflyer_is_supported()
{
    auto&& __result = appsflyer_is_supported();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__appsflyer_get_version()
{
    static std::string __result;
    __result = appsflyer_get_version();
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__appsflyer_get_sdk_version()
{
    static std::string __result;
    __result = appsflyer_get_sdk_version();
    return (char*)__result.c_str();
}

GMEXPORT char* __EXT_NATIVE__appsflyer_get_last_error()
{
    static std::string __result;
    __result = appsflyer_get_last_error();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_debug(double enabled)
{
    auto&& __result = appsflyer_set_debug(static_cast<bool>(enabled));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_conversion_data_listener(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = appsflyer_set_conversion_data_listener(callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_deep_link_listener(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = appsflyer_set_deep_link_listener(callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_deep_link_timeout(double milliseconds)
{
    auto&& __result = appsflyer_set_deep_link_timeout(static_cast<double>(milliseconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_one_link_custom_domains(char* domains)
{
    auto&& __result = appsflyer_set_one_link_custom_domains(domains);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_resolve_deep_link_urls(char* domains)
{
    auto&& __result = appsflyer_set_resolve_deep_link_urls(domains);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_customer_user_id(char* user_id)
{
    auto&& __result = appsflyer_set_customer_user_id(user_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_currency_code(char* currency)
{
    auto&& __result = appsflyer_set_currency_code(currency);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_additional_data(char* data_json)
{
    auto&& __result = appsflyer_set_additional_data(data_json);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_sharing_filter_for_partners(char* partners)
{
    auto&& __result = appsflyer_set_sharing_filter_for_partners(partners);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_min_time_between_sessions(double seconds)
{
    auto&& __result = appsflyer_set_min_time_between_sessions(static_cast<std::int32_t>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_disable_advertising_identifiers(double disabled)
{
    auto&& __result = appsflyer_set_disable_advertising_identifiers(static_cast<bool>(disabled));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_consent(double subject_to_gdpr, double data_usage, double ads_personalization, double ad_storage)
{
    auto&& __result = appsflyer_set_consent(static_cast<std::int32_t>(subject_to_gdpr), static_cast<std::int32_t>(data_usage), static_cast<std::int32_t>(ads_personalization), static_cast<std::int32_t>(ad_storage));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_enable_tcf_data_collection(double enabled)
{
    auto&& __result = appsflyer_enable_tcf_data_collection(static_cast<bool>(enabled));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_anonymize_user(double enabled)
{
    auto&& __result = appsflyer_anonymize_user(static_cast<bool>(enabled));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_stop(double stopped)
{
    auto&& __result = appsflyer_stop(static_cast<bool>(stopped));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_is_stopped()
{
    auto&& __result = appsflyer_is_stopped();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_get_tracking_authorization_status()
{
    auto&& __result = appsflyer_get_tracking_authorization_status();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_request_tracking_authorization(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = appsflyer_request_tracking_authorization(callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_att_wait_timeout(double seconds)
{
    auto&& __result = appsflyer_set_att_wait_timeout(static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_disable_skadnetwork(double disabled)
{
    auto&& __result = appsflyer_set_disable_skadnetwork(static_cast<bool>(disabled));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_init(char* dev_key, char* app_id)
{
    auto&& __result = appsflyer_init(dev_key, app_id);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_is_initialized()
{
    auto&& __result = appsflyer_is_initialized();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_start(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = appsflyer_start(callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_is_started()
{
    auto&& __result = appsflyer_is_started();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__appsflyer_get_appsflyer_id()
{
    static std::string __result;
    __result = appsflyer_get_appsflyer_id();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__appsflyer_log_event(char* name, char* values_json)
{
    auto&& __result = appsflyer_log_event(name, values_json);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_log_event_ex(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: name, type: String
    std::string_view name = gm::wire::codec::readValue<std::string_view>(__br);

    // field: values_json, type: String
    std::string_view values_json = gm::wire::codec::readValue<std::string_view>(__br);

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = appsflyer_log_event_ex(name, values_json, callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_log_revenue_event(char* name, double revenue, char* currency, char* values_json)
{
    auto&& __result = appsflyer_log_revenue_event(name, static_cast<double>(revenue), currency, values_json);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_log_ad_revenue(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: monetization_network, type: String
    std::string_view monetization_network = gm::wire::codec::readValue<std::string_view>(__br);

    // field: mediation_network, type: Int32
    std::int32_t mediation_network = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: currency, type: String
    std::string_view currency = gm::wire::codec::readValue<std::string_view>(__br);

    // field: revenue, type: Float64
    double revenue = gm::wire::codec::readValue<double>(__br);

    // field: extra_json, type: String
    std::string_view extra_json = gm::wire::codec::readValue<std::string_view>(__br);

    auto&& __result = appsflyer_log_ad_revenue(monetization_network, mediation_network, currency, revenue, extra_json);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_validate_and_log_purchase(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: purchase_type, type: Int32
    std::int32_t purchase_type = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: product_id, type: String
    std::string_view product_id = gm::wire::codec::readValue<std::string_view>(__br);

    // field: purchase_token, type: String
    std::string_view purchase_token = gm::wire::codec::readValue<std::string_view>(__br);

    // field: extra_json, type: String
    std::string_view extra_json = gm::wire::codec::readValue<std::string_view>(__br);

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    auto&& __result = appsflyer_validate_and_log_purchase(purchase_type, product_id, purchase_token, extra_json, callback);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_uninstall_token(char* token)
{
    auto&& __result = appsflyer_set_uninstall_token(token);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__appsflyer_set_use_uninstall_sandbox(double enabled)
{
    auto&& __result = appsflyer_set_use_uninstall_sandbox(static_cast<bool>(enabled));
    return static_cast<double>(__result);
}

