// GMAppsFlyer on Windows, macOS and Linux: AppsFlyer has no SDK for desktop games, so every function keeps the
// contract of spec.gmidl and answers NotSupported: values come back empty / false, and every function that takes a
// callback calls it exactly once with a failure. A game can therefore call the same code on every platform.

#include "native/GMAppsFlyerInternal_native.h"
#include "GMAppsFlyer_native.h"

#include <mutex>
#include <string>

using namespace gm::wire;
using namespace gm_structs;
using namespace gm_enums;

namespace
{
    constexpr const char* kVersion = "GMAppsFlyer 1.0.0 / desktop (no AppsFlyer SDK)";
    constexpr std::int32_t kNotSupported = static_cast<std::int32_t>(AppsFlyerStatus::NotSupported);

    std::mutex g_lock;
    std::string g_lastError;

    std::int32_t unsupported(const char* what)
    {
        std::lock_guard<std::mutex> lock(g_lock);
        g_lastError = std::string(what) + ": AppsFlyer has no SDK on this platform (Android, iOS and HTML5 only)";
        return kNotSupported;
    }

    AppsFlyerRequestResult requestFail(const char* what)
    {
        std::int32_t code = unsupported(what);
        return AppsFlyerRequestResult{ false, code, appsflyer_get_last_error() };
    }
}

bool appsflyer_is_supported() { return false; }
std::string appsflyer_get_version() { return kVersion; }
std::string appsflyer_get_sdk_version() { return ""; }

std::string appsflyer_get_last_error()
{
    std::lock_guard<std::mutex> lock(g_lock);
    return g_lastError;
}

std::int32_t appsflyer_set_debug(bool) { return unsupported("appsflyer_set_debug"); }

// Nothing will ever arrive: the listener is not kept.
std::int32_t appsflyer_set_conversion_data_listener(const GMFunction&) { return unsupported("appsflyer_set_conversion_data_listener"); }
std::int32_t appsflyer_set_deep_link_listener(const GMFunction&) { return unsupported("appsflyer_set_deep_link_listener"); }

std::int32_t appsflyer_set_deep_link_timeout(double) { return unsupported("appsflyer_set_deep_link_timeout"); }
std::int32_t appsflyer_set_one_link_custom_domains(std::string_view) { return unsupported("appsflyer_set_one_link_custom_domains"); }
std::int32_t appsflyer_set_resolve_deep_link_urls(std::string_view) { return unsupported("appsflyer_set_resolve_deep_link_urls"); }
std::int32_t appsflyer_set_customer_user_id(std::string_view) { return unsupported("appsflyer_set_customer_user_id"); }
std::int32_t appsflyer_set_currency_code(std::string_view) { return unsupported("appsflyer_set_currency_code"); }
std::int32_t appsflyer_set_additional_data(std::string_view) { return unsupported("appsflyer_set_additional_data"); }
std::int32_t appsflyer_set_sharing_filter_for_partners(std::string_view) { return unsupported("appsflyer_set_sharing_filter_for_partners"); }
std::int32_t appsflyer_set_min_time_between_sessions(std::int32_t) { return unsupported("appsflyer_set_min_time_between_sessions"); }
std::int32_t appsflyer_set_disable_advertising_identifiers(bool) { return unsupported("appsflyer_set_disable_advertising_identifiers"); }

std::int32_t appsflyer_set_consent(std::int32_t, std::int32_t, std::int32_t, std::int32_t) { return unsupported("appsflyer_set_consent"); }
std::int32_t appsflyer_enable_tcf_data_collection(bool) { return unsupported("appsflyer_enable_tcf_data_collection"); }
std::int32_t appsflyer_anonymize_user(bool) { return unsupported("appsflyer_anonymize_user"); }
std::int32_t appsflyer_stop(bool) { return unsupported("appsflyer_stop"); }
bool appsflyer_is_stopped() { return false; }

std::int32_t appsflyer_get_tracking_authorization_status() { return static_cast<std::int32_t>(AppsFlyerAttStatus::Unavailable); }

std::int32_t appsflyer_request_tracking_authorization(const GMFunction& callback)
{
    std::int32_t r = unsupported("appsflyer_request_tracking_authorization");
    if (callback) callback.call(static_cast<double>(AppsFlyerAttStatus::Unavailable));
    return r;
}

std::int32_t appsflyer_set_att_wait_timeout(double) { return unsupported("appsflyer_set_att_wait_timeout"); }
std::int32_t appsflyer_set_disable_skadnetwork(bool) { return unsupported("appsflyer_set_disable_skadnetwork"); }

std::int32_t appsflyer_init(std::string_view, std::string_view) { return unsupported("appsflyer_init"); }
bool appsflyer_is_initialized() { return false; }

std::int32_t appsflyer_start(const GMFunction& callback)
{
    AppsFlyerRequestResult r = requestFail("appsflyer_start");
    if (callback) callback.call(r);
    return r.error_code;
}

bool appsflyer_is_started() { return false; }
std::string appsflyer_get_appsflyer_id() { return ""; }

std::int32_t appsflyer_log_event(std::string_view, std::string_view) { return unsupported("appsflyer_log_event"); }

std::int32_t appsflyer_log_event_ex(std::string_view, std::string_view, const GMFunction& callback)
{
    AppsFlyerRequestResult r = requestFail("appsflyer_log_event_ex");
    if (callback) callback.call(r);
    return r.error_code;
}

std::int32_t appsflyer_log_revenue_event(std::string_view, double, std::string_view, std::string_view) { return unsupported("appsflyer_log_revenue_event"); }
std::int32_t appsflyer_log_ad_revenue(std::string_view, std::int32_t, std::string_view, double, std::string_view) { return unsupported("appsflyer_log_ad_revenue"); }

std::int32_t appsflyer_validate_and_log_purchase(std::int32_t, std::string_view, std::string_view, std::string_view, const GMFunction& callback)
{
    std::int32_t code = unsupported("appsflyer_validate_and_log_purchase");
    if (callback) callback.call(AppsFlyerValidationResult{ false, code, appsflyer_get_last_error(), "{}" });
    return code;
}

std::int32_t appsflyer_set_uninstall_token(std::string_view) { return unsupported("appsflyer_set_uninstall_token"); }
std::int32_t appsflyer_set_use_uninstall_sandbox(bool) { return unsupported("appsflyer_set_use_uninstall_sandbox"); }
