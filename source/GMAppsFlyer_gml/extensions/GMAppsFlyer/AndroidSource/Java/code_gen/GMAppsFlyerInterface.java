// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName};
import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.enums.*;
import ${YYAndroidPackageName}.records.*;

public interface GMAppsFlyerInterface {
    public boolean appsflyer_is_supported();
    public String appsflyer_get_version();
    public String appsflyer_get_sdk_version();
    public String appsflyer_get_last_error();
    public int appsflyer_set_debug(boolean enabled);
    public int appsflyer_set_conversion_data_listener(GMFunction callback);
    public int appsflyer_set_deep_link_listener(GMFunction callback);
    public int appsflyer_set_deep_link_timeout(double milliseconds);
    public int appsflyer_set_one_link_custom_domains(String domains);
    public int appsflyer_set_resolve_deep_link_urls(String domains);
    public int appsflyer_set_customer_user_id(String user_id);
    public int appsflyer_set_currency_code(String currency);
    public int appsflyer_set_additional_data(String data_json);
    public int appsflyer_set_sharing_filter_for_partners(String partners);
    public int appsflyer_set_min_time_between_sessions(int seconds);
    public int appsflyer_set_disable_advertising_identifiers(boolean disabled);
    public int appsflyer_set_consent(int subject_to_gdpr, int data_usage, int ads_personalization, int ad_storage);
    public int appsflyer_enable_tcf_data_collection(boolean enabled);
    public int appsflyer_anonymize_user(boolean enabled);
    public int appsflyer_stop(boolean stopped);
    public boolean appsflyer_is_stopped();
    public int appsflyer_get_tracking_authorization_status();
    public int appsflyer_request_tracking_authorization(GMFunction callback);
    public int appsflyer_set_att_wait_timeout(double seconds);
    public int appsflyer_set_disable_skadnetwork(boolean disabled);
    public int appsflyer_init(String dev_key, String app_id);
    public boolean appsflyer_is_initialized();
    public int appsflyer_start(GMFunction callback);
    public boolean appsflyer_is_started();
    public String appsflyer_get_appsflyer_id();
    public int appsflyer_log_event(String name, String values_json);
    public int appsflyer_log_event_ex(String name, String values_json, GMFunction callback);
    public int appsflyer_log_revenue_event(String name, double revenue, String currency, String values_json);
    public int appsflyer_log_ad_revenue(String monetization_network, int mediation_network, String currency, double revenue, String extra_json);
    public int appsflyer_validate_and_log_purchase(int purchase_type, String product_id, String purchase_token, String extra_json, GMFunction callback);
    public int appsflyer_set_uninstall_token(String token);
    public int appsflyer_set_use_uninstall_sandbox(boolean enabled);
}