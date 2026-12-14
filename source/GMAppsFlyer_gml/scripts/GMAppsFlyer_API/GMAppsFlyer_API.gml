// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum AppsFlyerStatus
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
}

enum AppsFlyerDeepLinkStatus
{
    NotFound = 0,
    Found = 1,
    Error = 2
}

enum AppsFlyerMediationNetwork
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
}

enum AppsFlyerPurchaseType
{
    Subscription = 0,
    OneTimePurchase = 1
}

enum AppsFlyerConsentValue
{
    Unknown = -1,
    No = 0,
    Yes = 1
}

enum AppsFlyerAttStatus
{
    Unavailable = -1,
    NotDetermined = 0,
    Restricted = 1,
    Denied = 2,
    Authorized = 3
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.AppsFlyerRequestResult}
 */
function AppsFlyerRequestResult() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1633475315;

    self.success = undefined;
    self.error_code = undefined;
    self.error_message = undefined;

}

/**
 * @returns {Struct.AppsFlyerConversionData}
 */
function AppsFlyerConversionData() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1543538013;

    self.success = undefined;
    self.error_message = undefined;
    self.is_first_launch = undefined;
    self.af_status = undefined;
    self.media_source = undefined;
    self.campaign = undefined;
    self.data_json = undefined;

}

/**
 * @returns {Struct.AppsFlyerDeepLinkData}
 */
function AppsFlyerDeepLinkData() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2776736339;

    self.status = undefined;
    self.error_message = undefined;
    self.is_deferred = undefined;
    self.deep_link_value = undefined;
    self.media_source = undefined;
    self.campaign = undefined;
    self.campaign_id = undefined;
    self.match_type = undefined;
    self.af_sub1 = undefined;
    self.af_sub2 = undefined;
    self.af_sub3 = undefined;
    self.af_sub4 = undefined;
    self.af_sub5 = undefined;
    self.data_json = undefined;

}

/**
 * @returns {Struct.AppsFlyerValidationResult}
 */
function AppsFlyerValidationResult() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3863653291;

    self.success = undefined;
    self.error_code = undefined;
    self.error_message = undefined;
    self.result_json = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __AppsFlyerRequestResult_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.AppsFlyerRequestResult} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __AppsFlyerRequestResult_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error_code, type: Int32
        if (!is_numeric(self.error_code)) show_error($"{_where} :: self.error_code expected number", true);
        buffer_write(_buffer, buffer_s32, self.error_code);

        // field: error_message, type: String
        if (!is_string(self.error_message)) show_error($"{_where} :: self.error_message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.error_message));
        buffer_write(_buffer, buffer_string, self.error_message);

    }
}

/**
 * @func __AppsFlyerRequestResult_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.AppsFlyerRequestResult}
 * @ignore
 */
function __AppsFlyerRequestResult_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new AppsFlyerRequestResult();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error_code, type: Int32
        self.error_code = buffer_read(_buffer, buffer_s32);

        // field: error_message, type: String
        buffer_read(_buffer, buffer_u32);
        self.error_message = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __AppsFlyerConversionData_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.AppsFlyerConversionData} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __AppsFlyerConversionData_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error_message, type: String
        if (!is_string(self.error_message)) show_error($"{_where} :: self.error_message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.error_message));
        buffer_write(_buffer, buffer_string, self.error_message);

        // field: is_first_launch, type: Bool
        if (!is_bool(self.is_first_launch)) show_error($"{_where} :: self.is_first_launch expected bool", true);
        buffer_write(_buffer, buffer_bool, self.is_first_launch);

        // field: af_status, type: String
        if (!is_string(self.af_status)) show_error($"{_where} :: self.af_status expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.af_status));
        buffer_write(_buffer, buffer_string, self.af_status);

        // field: media_source, type: String
        if (!is_string(self.media_source)) show_error($"{_where} :: self.media_source expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.media_source));
        buffer_write(_buffer, buffer_string, self.media_source);

        // field: campaign, type: String
        if (!is_string(self.campaign)) show_error($"{_where} :: self.campaign expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.campaign));
        buffer_write(_buffer, buffer_string, self.campaign);

        // field: data_json, type: String
        if (!is_string(self.data_json)) show_error($"{_where} :: self.data_json expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.data_json));
        buffer_write(_buffer, buffer_string, self.data_json);

    }
}

/**
 * @func __AppsFlyerConversionData_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.AppsFlyerConversionData}
 * @ignore
 */
function __AppsFlyerConversionData_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new AppsFlyerConversionData();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error_message, type: String
        buffer_read(_buffer, buffer_u32);
        self.error_message = buffer_read(_buffer, buffer_string);

        // field: is_first_launch, type: Bool
        self.is_first_launch = bool(buffer_read(_buffer, buffer_bool));

        // field: af_status, type: String
        buffer_read(_buffer, buffer_u32);
        self.af_status = buffer_read(_buffer, buffer_string);

        // field: media_source, type: String
        buffer_read(_buffer, buffer_u32);
        self.media_source = buffer_read(_buffer, buffer_string);

        // field: campaign, type: String
        buffer_read(_buffer, buffer_u32);
        self.campaign = buffer_read(_buffer, buffer_string);

        // field: data_json, type: String
        buffer_read(_buffer, buffer_u32);
        self.data_json = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __AppsFlyerDeepLinkData_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.AppsFlyerDeepLinkData} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __AppsFlyerDeepLinkData_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: status, type: Int32
        if (!is_numeric(self.status)) show_error($"{_where} :: self.status expected number", true);
        buffer_write(_buffer, buffer_s32, self.status);

        // field: error_message, type: String
        if (!is_string(self.error_message)) show_error($"{_where} :: self.error_message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.error_message));
        buffer_write(_buffer, buffer_string, self.error_message);

        // field: is_deferred, type: Bool
        if (!is_bool(self.is_deferred)) show_error($"{_where} :: self.is_deferred expected bool", true);
        buffer_write(_buffer, buffer_bool, self.is_deferred);

        // field: deep_link_value, type: String
        if (!is_string(self.deep_link_value)) show_error($"{_where} :: self.deep_link_value expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.deep_link_value));
        buffer_write(_buffer, buffer_string, self.deep_link_value);

        // field: media_source, type: String
        if (!is_string(self.media_source)) show_error($"{_where} :: self.media_source expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.media_source));
        buffer_write(_buffer, buffer_string, self.media_source);

        // field: campaign, type: String
        if (!is_string(self.campaign)) show_error($"{_where} :: self.campaign expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.campaign));
        buffer_write(_buffer, buffer_string, self.campaign);

        // field: campaign_id, type: String
        if (!is_string(self.campaign_id)) show_error($"{_where} :: self.campaign_id expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.campaign_id));
        buffer_write(_buffer, buffer_string, self.campaign_id);

        // field: match_type, type: String
        if (!is_string(self.match_type)) show_error($"{_where} :: self.match_type expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.match_type));
        buffer_write(_buffer, buffer_string, self.match_type);

        // field: af_sub1, type: String
        if (!is_string(self.af_sub1)) show_error($"{_where} :: self.af_sub1 expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.af_sub1));
        buffer_write(_buffer, buffer_string, self.af_sub1);

        // field: af_sub2, type: String
        if (!is_string(self.af_sub2)) show_error($"{_where} :: self.af_sub2 expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.af_sub2));
        buffer_write(_buffer, buffer_string, self.af_sub2);

        // field: af_sub3, type: String
        if (!is_string(self.af_sub3)) show_error($"{_where} :: self.af_sub3 expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.af_sub3));
        buffer_write(_buffer, buffer_string, self.af_sub3);

        // field: af_sub4, type: String
        if (!is_string(self.af_sub4)) show_error($"{_where} :: self.af_sub4 expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.af_sub4));
        buffer_write(_buffer, buffer_string, self.af_sub4);

        // field: af_sub5, type: String
        if (!is_string(self.af_sub5)) show_error($"{_where} :: self.af_sub5 expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.af_sub5));
        buffer_write(_buffer, buffer_string, self.af_sub5);

        // field: data_json, type: String
        if (!is_string(self.data_json)) show_error($"{_where} :: self.data_json expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.data_json));
        buffer_write(_buffer, buffer_string, self.data_json);

    }
}

/**
 * @func __AppsFlyerDeepLinkData_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.AppsFlyerDeepLinkData}
 * @ignore
 */
function __AppsFlyerDeepLinkData_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new AppsFlyerDeepLinkData();
    with (_inst)
    {
        // field: status, type: Int32
        self.status = buffer_read(_buffer, buffer_s32);

        // field: error_message, type: String
        buffer_read(_buffer, buffer_u32);
        self.error_message = buffer_read(_buffer, buffer_string);

        // field: is_deferred, type: Bool
        self.is_deferred = bool(buffer_read(_buffer, buffer_bool));

        // field: deep_link_value, type: String
        buffer_read(_buffer, buffer_u32);
        self.deep_link_value = buffer_read(_buffer, buffer_string);

        // field: media_source, type: String
        buffer_read(_buffer, buffer_u32);
        self.media_source = buffer_read(_buffer, buffer_string);

        // field: campaign, type: String
        buffer_read(_buffer, buffer_u32);
        self.campaign = buffer_read(_buffer, buffer_string);

        // field: campaign_id, type: String
        buffer_read(_buffer, buffer_u32);
        self.campaign_id = buffer_read(_buffer, buffer_string);

        // field: match_type, type: String
        buffer_read(_buffer, buffer_u32);
        self.match_type = buffer_read(_buffer, buffer_string);

        // field: af_sub1, type: String
        buffer_read(_buffer, buffer_u32);
        self.af_sub1 = buffer_read(_buffer, buffer_string);

        // field: af_sub2, type: String
        buffer_read(_buffer, buffer_u32);
        self.af_sub2 = buffer_read(_buffer, buffer_string);

        // field: af_sub3, type: String
        buffer_read(_buffer, buffer_u32);
        self.af_sub3 = buffer_read(_buffer, buffer_string);

        // field: af_sub4, type: String
        buffer_read(_buffer, buffer_u32);
        self.af_sub4 = buffer_read(_buffer, buffer_string);

        // field: af_sub5, type: String
        buffer_read(_buffer, buffer_u32);
        self.af_sub5 = buffer_read(_buffer, buffer_string);

        // field: data_json, type: String
        buffer_read(_buffer, buffer_u32);
        self.data_json = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __AppsFlyerValidationResult_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.AppsFlyerValidationResult} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __AppsFlyerValidationResult_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error_code, type: Int32
        if (!is_numeric(self.error_code)) show_error($"{_where} :: self.error_code expected number", true);
        buffer_write(_buffer, buffer_s32, self.error_code);

        // field: error_message, type: String
        if (!is_string(self.error_message)) show_error($"{_where} :: self.error_message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.error_message));
        buffer_write(_buffer, buffer_string, self.error_message);

        // field: result_json, type: String
        if (!is_string(self.result_json)) show_error($"{_where} :: self.result_json expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.result_json));
        buffer_write(_buffer, buffer_string, self.result_json);

    }
}

/**
 * @func __AppsFlyerValidationResult_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.AppsFlyerValidationResult}
 * @ignore
 */
function __AppsFlyerValidationResult_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new AppsFlyerValidationResult();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error_code, type: Int32
        self.error_code = buffer_read(_buffer, buffer_s32);

        // field: error_message, type: String
        buffer_read(_buffer, buffer_u32);
        self.error_message = buffer_read(_buffer, buffer_string);

        // field: result_json, type: String
        buffer_read(_buffer, buffer_u32);
        self.result_json = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function appsflyer_is_supported (no wrapper is required)


// Skipping function appsflyer_get_version (no wrapper is required)


// Skipping function appsflyer_get_sdk_version (no wrapper is required)


// Skipping function appsflyer_get_last_error (no wrapper is required)


// Skipping function appsflyer_set_debug (no wrapper is required)


/**
 * @param {Function} _callback
 * @returns {Real}
 */
function appsflyer_set_conversion_data_listener(_callback)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMAppsFlyer_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __appsflyer_set_conversion_data_listener(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function appsflyer_set_deep_link_listener(_callback)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMAppsFlyer_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __appsflyer_set_deep_link_listener(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function appsflyer_set_deep_link_timeout (no wrapper is required)


// Skipping function appsflyer_set_one_link_custom_domains (no wrapper is required)


// Skipping function appsflyer_set_resolve_deep_link_urls (no wrapper is required)


// Skipping function appsflyer_set_customer_user_id (no wrapper is required)


// Skipping function appsflyer_set_currency_code (no wrapper is required)


// Skipping function appsflyer_set_additional_data (no wrapper is required)


// Skipping function appsflyer_set_sharing_filter_for_partners (no wrapper is required)


// Skipping function appsflyer_set_min_time_between_sessions (no wrapper is required)


// Skipping function appsflyer_set_disable_advertising_identifiers (no wrapper is required)


// Skipping function appsflyer_set_consent (no wrapper is required)


// Skipping function appsflyer_enable_tcf_data_collection (no wrapper is required)


// Skipping function appsflyer_anonymize_user (no wrapper is required)


// Skipping function appsflyer_stop (no wrapper is required)


// Skipping function appsflyer_is_stopped (no wrapper is required)


// Skipping function appsflyer_get_tracking_authorization_status (no wrapper is required)


/**
 * @param {Function} _callback
 * @returns {Real}
 */
function appsflyer_request_tracking_authorization(_callback)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMAppsFlyer_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __appsflyer_request_tracking_authorization(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function appsflyer_set_att_wait_timeout (no wrapper is required)


// Skipping function appsflyer_set_disable_skadnetwork (no wrapper is required)


// Skipping function appsflyer_init (no wrapper is required)


// Skipping function appsflyer_is_initialized (no wrapper is required)


/**
 * @param {Function} _callback
 * @returns {Real}
 */
function appsflyer_start(_callback)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMAppsFlyer_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __appsflyer_start(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function appsflyer_is_started (no wrapper is required)


// Skipping function appsflyer_get_appsflyer_id (no wrapper is required)


// Skipping function appsflyer_log_event (no wrapper is required)


/**
 * @param {String} _name
 * @param {String} _values_json
 * @param {Function} _callback
 * @returns {Real}
 */
function appsflyer_log_event_ex(_name, _values_json, _callback)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMAppsFlyer_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _name, type: String
    if (!is_string(_name)) show_error($"{_GMFUNCTION_} :: _name expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_name));
    buffer_write(__args_buffer__, buffer_string, _name);

    // param: _values_json, type: String
    if (!is_string(_values_json)) show_error($"{_GMFUNCTION_} :: _values_json expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_values_json));
    buffer_write(__args_buffer__, buffer_string, _values_json);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __appsflyer_log_event_ex(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function appsflyer_log_revenue_event (no wrapper is required)


/**
 * @param {String} _monetization_network
 * @param {Real} _mediation_network
 * @param {String} _currency
 * @param {Real} _revenue
 * @param {String} _extra_json
 * @returns {Real}
 */
function appsflyer_log_ad_revenue(_monetization_network, _mediation_network, _currency, _revenue, _extra_json)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _monetization_network, type: String
    if (!is_string(_monetization_network)) show_error($"{_GMFUNCTION_} :: _monetization_network expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_monetization_network));
    buffer_write(__args_buffer__, buffer_string, _monetization_network);

    // param: _mediation_network, type: Int32
    if (!is_numeric(_mediation_network)) show_error($"{_GMFUNCTION_} :: _mediation_network expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _mediation_network);

    // param: _currency, type: String
    if (!is_string(_currency)) show_error($"{_GMFUNCTION_} :: _currency expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_currency));
    buffer_write(__args_buffer__, buffer_string, _currency);

    // param: _revenue, type: Float64
    if (!is_numeric(_revenue)) show_error($"{_GMFUNCTION_} :: _revenue expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _revenue);

    // param: _extra_json, type: String
    if (!is_string(_extra_json)) show_error($"{_GMFUNCTION_} :: _extra_json expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_extra_json));
    buffer_write(__args_buffer__, buffer_string, _extra_json);

    var __return_value__ = __appsflyer_log_ad_revenue(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _purchase_type
 * @param {String} _product_id
 * @param {String} _purchase_token
 * @param {String} _extra_json
 * @param {Function} _callback
 * @returns {Real}
 */
function appsflyer_validate_and_log_purchase(_purchase_type, _product_id, _purchase_token, _extra_json, _callback)
{
    var __available__ = __GMAppsFlyer_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMAppsFlyer_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _purchase_type, type: Int32
    if (!is_numeric(_purchase_type)) show_error($"{_GMFUNCTION_} :: _purchase_type expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _purchase_type);

    // param: _product_id, type: String
    if (!is_string(_product_id)) show_error($"{_GMFUNCTION_} :: _product_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_id));
    buffer_write(__args_buffer__, buffer_string, _product_id);

    // param: _purchase_token, type: String
    if (!is_string(_purchase_token)) show_error($"{_GMFUNCTION_} :: _purchase_token expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_purchase_token));
    buffer_write(__args_buffer__, buffer_string, _purchase_token);

    // param: _extra_json, type: String
    if (!is_string(_extra_json)) show_error($"{_GMFUNCTION_} :: _extra_json expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_extra_json));
    buffer_write(__args_buffer__, buffer_string, _extra_json);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __appsflyer_validate_and_log_purchase(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function appsflyer_set_uninstall_token (no wrapper is required)


// Skipping function appsflyer_set_use_uninstall_sandbox (no wrapper is required)


/// @ignore
function __GMAppsFlyer_get_decoders()
{
    static __decoders__ = [
        __AppsFlyerRequestResult_decode,
        __AppsFlyerConversionData_decode,
        __AppsFlyerDeepLinkData_decode,
        __AppsFlyerValidationResult_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMAppsFlyer_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(__GMAppsFlyer_invocation_handler, __GMAppsFlyer_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMAppsFlyer_is_available()
{
    static __available__ = extension_exists("GMAppsFlyer");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export AppsFlyerStatus, AppsFlyerDeepLinkStatus, AppsFlyerMediationNetwork, AppsFlyerPurchaseType, AppsFlyerConsentValue, AppsFlyerAttStatus, AppsFlyerRequestResult, AppsFlyerConversionData, AppsFlyerDeepLinkData, AppsFlyerValidationResult, appsflyer_set_conversion_data_listener, appsflyer_set_deep_link_listener, appsflyer_request_tracking_authorization, appsflyer_start, appsflyer_log_event_ex, appsflyer_log_ad_revenue, appsflyer_validate_and_log_purchase
