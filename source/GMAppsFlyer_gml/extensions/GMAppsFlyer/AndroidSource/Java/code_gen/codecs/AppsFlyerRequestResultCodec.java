// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;

public final class AppsFlyerRequestResultCodec {
    private AppsFlyerRequestResultCodec()
    {
    }
    public static AppsFlyerRequestResult read(ByteBuffer b)
    {
        boolean success = GMExtWire.readBool(b);

        int error_code = GMExtWire.readI32(b);

        String error_message = GMExtWire.readString(b);

        return new AppsFlyerRequestResult(success, error_code, error_message);
    }

    public static void write(GMExtWire.IByteWriter b, AppsFlyerRequestResult obj)
    {
        GMExtWire.writeBool(b, obj.success());

        GMExtWire.writeI32(b, obj.error_code());

        GMExtWire.writeString(b, obj.error_message());

    }
}