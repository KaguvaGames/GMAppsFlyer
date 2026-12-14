// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;

public final class AppsFlyerDeepLinkDataCodec {
    private AppsFlyerDeepLinkDataCodec()
    {
    }
    public static AppsFlyerDeepLinkData read(ByteBuffer b)
    {
        int status = GMExtWire.readI32(b);

        String error_message = GMExtWire.readString(b);

        boolean is_deferred = GMExtWire.readBool(b);

        String deep_link_value = GMExtWire.readString(b);

        String media_source = GMExtWire.readString(b);

        String campaign = GMExtWire.readString(b);

        String campaign_id = GMExtWire.readString(b);

        String match_type = GMExtWire.readString(b);

        String af_sub1 = GMExtWire.readString(b);

        String af_sub2 = GMExtWire.readString(b);

        String af_sub3 = GMExtWire.readString(b);

        String af_sub4 = GMExtWire.readString(b);

        String af_sub5 = GMExtWire.readString(b);

        String data_json = GMExtWire.readString(b);

        return new AppsFlyerDeepLinkData(status, error_message, is_deferred, deep_link_value, media_source, campaign, campaign_id, match_type, af_sub1, af_sub2, af_sub3, af_sub4, af_sub5, data_json);
    }

    public static void write(GMExtWire.IByteWriter b, AppsFlyerDeepLinkData obj)
    {
        GMExtWire.writeI32(b, obj.status());

        GMExtWire.writeString(b, obj.error_message());

        GMExtWire.writeBool(b, obj.is_deferred());

        GMExtWire.writeString(b, obj.deep_link_value());

        GMExtWire.writeString(b, obj.media_source());

        GMExtWire.writeString(b, obj.campaign());

        GMExtWire.writeString(b, obj.campaign_id());

        GMExtWire.writeString(b, obj.match_type());

        GMExtWire.writeString(b, obj.af_sub1());

        GMExtWire.writeString(b, obj.af_sub2());

        GMExtWire.writeString(b, obj.af_sub3());

        GMExtWire.writeString(b, obj.af_sub4());

        GMExtWire.writeString(b, obj.af_sub5());

        GMExtWire.writeString(b, obj.data_json());

    }
}