// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;

public final class AppsFlyerConversionDataCodec {
    private AppsFlyerConversionDataCodec()
    {
    }
    public static AppsFlyerConversionData read(ByteBuffer b)
    {
        boolean success = GMExtWire.readBool(b);

        String error_message = GMExtWire.readString(b);

        boolean is_first_launch = GMExtWire.readBool(b);

        String af_status = GMExtWire.readString(b);

        String media_source = GMExtWire.readString(b);

        String campaign = GMExtWire.readString(b);

        String data_json = GMExtWire.readString(b);

        return new AppsFlyerConversionData(success, error_message, is_first_launch, af_status, media_source, campaign, data_json);
    }

    public static void write(GMExtWire.IByteWriter b, AppsFlyerConversionData obj)
    {
        GMExtWire.writeBool(b, obj.success());

        GMExtWire.writeString(b, obj.error_message());

        GMExtWire.writeBool(b, obj.is_first_launch());

        GMExtWire.writeString(b, obj.af_status());

        GMExtWire.writeString(b, obj.media_source());

        GMExtWire.writeString(b, obj.campaign());

        GMExtWire.writeString(b, obj.data_json());

    }
}