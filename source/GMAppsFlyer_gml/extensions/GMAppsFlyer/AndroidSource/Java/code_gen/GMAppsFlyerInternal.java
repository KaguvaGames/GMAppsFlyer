// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName};

import java.nio.ByteBuffer;
import java.util.*;
import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;
import ${YYAndroidPackageName}.codecs.*;
import ${YYAndroidPackageName}.enums.*;

public abstract class GMAppsFlyerInternal extends RunnerSocial implements GMAppsFlyerInterface {

    private final GMExtWire.DispatchQueue __dispatch_queue = new GMExtWire.DispatchQueue();
    public double __EXT_NATIVE__GMAppsFlyer_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __dispatch_queue.fetch(__ret_buffer);
    }

    public double __EXT_NATIVE__appsflyer_is_supported()
    {
        boolean __result = appsflyer_is_supported();
        return __result ? 1.0 : 0.0;
    }

    public String __EXT_NATIVE__appsflyer_get_version()
    {
        String __result = appsflyer_get_version();
        return __result;
    }

    public String __EXT_NATIVE__appsflyer_get_sdk_version()
    {
        String __result = appsflyer_get_sdk_version();
        return __result;
    }

    public String __EXT_NATIVE__appsflyer_get_last_error()
    {
        String __result = appsflyer_get_last_error();
        return __result;
    }

    public double __EXT_NATIVE__appsflyer_set_debug(double enabled)
    {
        int __result = appsflyer_set_debug(enabled != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_conversion_data_listener(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = appsflyer_set_conversion_data_listener(callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_deep_link_listener(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = appsflyer_set_deep_link_listener(callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_deep_link_timeout(double milliseconds)
    {
        int __result = appsflyer_set_deep_link_timeout((double)milliseconds);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_one_link_custom_domains(String domains)
    {
        int __result = appsflyer_set_one_link_custom_domains(domains);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_resolve_deep_link_urls(String domains)
    {
        int __result = appsflyer_set_resolve_deep_link_urls(domains);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_customer_user_id(String user_id)
    {
        int __result = appsflyer_set_customer_user_id(user_id);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_currency_code(String currency)
    {
        int __result = appsflyer_set_currency_code(currency);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_additional_data(String data_json)
    {
        int __result = appsflyer_set_additional_data(data_json);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_sharing_filter_for_partners(String partners)
    {
        int __result = appsflyer_set_sharing_filter_for_partners(partners);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_min_time_between_sessions(double seconds)
    {
        int __result = appsflyer_set_min_time_between_sessions((int)seconds);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_disable_advertising_identifiers(double disabled)
    {
        int __result = appsflyer_set_disable_advertising_identifiers(disabled != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_consent(double subject_to_gdpr, double data_usage, double ads_personalization, double ad_storage)
    {
        int __result = appsflyer_set_consent((int)subject_to_gdpr, (int)data_usage, (int)ads_personalization, (int)ad_storage);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_enable_tcf_data_collection(double enabled)
    {
        int __result = appsflyer_enable_tcf_data_collection(enabled != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_anonymize_user(double enabled)
    {
        int __result = appsflyer_anonymize_user(enabled != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_stop(double stopped)
    {
        int __result = appsflyer_stop(stopped != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_is_stopped()
    {
        boolean __result = appsflyer_is_stopped();
        return __result ? 1.0 : 0.0;
    }

    public double __EXT_NATIVE__appsflyer_get_tracking_authorization_status()
    {
        int __result = appsflyer_get_tracking_authorization_status();
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_request_tracking_authorization(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = appsflyer_request_tracking_authorization(callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_att_wait_timeout(double seconds)
    {
        int __result = appsflyer_set_att_wait_timeout((double)seconds);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_disable_skadnetwork(double disabled)
    {
        int __result = appsflyer_set_disable_skadnetwork(disabled != 0);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_init(String dev_key, String app_id)
    {
        int __result = appsflyer_init(dev_key, app_id);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_is_initialized()
    {
        boolean __result = appsflyer_is_initialized();
        return __result ? 1.0 : 0.0;
    }

    public double __EXT_NATIVE__appsflyer_start(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = appsflyer_start(callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_is_started()
    {
        boolean __result = appsflyer_is_started();
        return __result ? 1.0 : 0.0;
    }

    public String __EXT_NATIVE__appsflyer_get_appsflyer_id()
    {
        String __result = appsflyer_get_appsflyer_id();
        return __result;
    }

    public double __EXT_NATIVE__appsflyer_log_event(String name, String values_json)
    {
        int __result = appsflyer_log_event(name, values_json);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_log_event_ex(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: name, type: String
        String name = GMExtWire.readString(__arg_buffer);

        // field: values_json, type: String
        String values_json = GMExtWire.readString(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = appsflyer_log_event_ex(name, values_json, callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_log_revenue_event(String name, double revenue, String currency, String values_json)
    {
        int __result = appsflyer_log_revenue_event(name, (double)revenue, currency, values_json);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_log_ad_revenue(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: monetization_network, type: String
        String monetization_network = GMExtWire.readString(__arg_buffer);

        // field: mediation_network, type: Int32
        int mediation_network = GMExtWire.readI32(__arg_buffer);

        // field: currency, type: String
        String currency = GMExtWire.readString(__arg_buffer);

        // field: revenue, type: Float64
        double revenue = GMExtWire.readF64(__arg_buffer);

        // field: extra_json, type: String
        String extra_json = GMExtWire.readString(__arg_buffer);

        int __result = appsflyer_log_ad_revenue(monetization_network, mediation_network, currency, revenue, extra_json);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_validate_and_log_purchase(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        GMExtWire.order(__arg_buffer);

        // field: purchase_type, type: Int32
        int purchase_type = GMExtWire.readI32(__arg_buffer);

        // field: product_id, type: String
        String product_id = GMExtWire.readString(__arg_buffer);

        // field: purchase_token, type: String
        String purchase_token = GMExtWire.readString(__arg_buffer);

        // field: extra_json, type: String
        String extra_json = GMExtWire.readString(__arg_buffer);

        // field: callback, type: Function
        GMFunction callback = GMExtWire.readGMFunction(__arg_buffer, __dispatch_queue);

        int __result = appsflyer_validate_and_log_purchase(purchase_type, product_id, purchase_token, extra_json, callback);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_uninstall_token(String token)
    {
        int __result = appsflyer_set_uninstall_token(token);
        return (double)__result;
    }

    public double __EXT_NATIVE__appsflyer_set_use_uninstall_sandbox(double enabled)
    {
        int __result = appsflyer_set_use_uninstall_sandbox(enabled != 0);
        return (double)__result;
    }

}