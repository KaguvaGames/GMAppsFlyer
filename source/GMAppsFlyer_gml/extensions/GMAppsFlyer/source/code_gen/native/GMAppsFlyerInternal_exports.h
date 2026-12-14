// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include "core/GMExtUtils.h"

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMAppsFlyer_invocation_handler(char* __ret_buffer, double __ret_buffer_length);

GMEXPORT double __EXT_NATIVE__appsflyer_is_supported();
GMEXPORT char* __EXT_NATIVE__appsflyer_get_version();
GMEXPORT char* __EXT_NATIVE__appsflyer_get_sdk_version();
GMEXPORT char* __EXT_NATIVE__appsflyer_get_last_error();
GMEXPORT double __EXT_NATIVE__appsflyer_set_debug(double enabled);
GMEXPORT double __EXT_NATIVE__appsflyer_set_conversion_data_listener(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_set_deep_link_listener(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_set_deep_link_timeout(double milliseconds);
GMEXPORT double __EXT_NATIVE__appsflyer_set_one_link_custom_domains(char* domains);
GMEXPORT double __EXT_NATIVE__appsflyer_set_resolve_deep_link_urls(char* domains);
GMEXPORT double __EXT_NATIVE__appsflyer_set_customer_user_id(char* user_id);
GMEXPORT double __EXT_NATIVE__appsflyer_set_currency_code(char* currency);
GMEXPORT double __EXT_NATIVE__appsflyer_set_additional_data(char* data_json);
GMEXPORT double __EXT_NATIVE__appsflyer_set_sharing_filter_for_partners(char* partners);
GMEXPORT double __EXT_NATIVE__appsflyer_set_min_time_between_sessions(double seconds);
GMEXPORT double __EXT_NATIVE__appsflyer_set_disable_advertising_identifiers(double disabled);
GMEXPORT double __EXT_NATIVE__appsflyer_set_consent(double subject_to_gdpr, double data_usage, double ads_personalization, double ad_storage);
GMEXPORT double __EXT_NATIVE__appsflyer_enable_tcf_data_collection(double enabled);
GMEXPORT double __EXT_NATIVE__appsflyer_anonymize_user(double enabled);
GMEXPORT double __EXT_NATIVE__appsflyer_stop(double stopped);
GMEXPORT double __EXT_NATIVE__appsflyer_is_stopped();
GMEXPORT double __EXT_NATIVE__appsflyer_get_tracking_authorization_status();
GMEXPORT double __EXT_NATIVE__appsflyer_request_tracking_authorization(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_set_att_wait_timeout(double seconds);
GMEXPORT double __EXT_NATIVE__appsflyer_set_disable_skadnetwork(double disabled);
GMEXPORT double __EXT_NATIVE__appsflyer_init(char* dev_key, char* app_id);
GMEXPORT double __EXT_NATIVE__appsflyer_is_initialized();
GMEXPORT double __EXT_NATIVE__appsflyer_start(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_is_started();
GMEXPORT char* __EXT_NATIVE__appsflyer_get_appsflyer_id();
GMEXPORT double __EXT_NATIVE__appsflyer_log_event(char* name, char* values_json);
GMEXPORT double __EXT_NATIVE__appsflyer_log_event_ex(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_log_revenue_event(char* name, double revenue, char* currency, char* values_json);
GMEXPORT double __EXT_NATIVE__appsflyer_log_ad_revenue(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_validate_and_log_purchase(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__appsflyer_set_uninstall_token(char* token);
GMEXPORT double __EXT_NATIVE__appsflyer_set_use_uninstall_sandbox(double enabled);

