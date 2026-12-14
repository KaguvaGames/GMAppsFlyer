// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.codecs;

import java.nio.ByteBuffer;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.records.*;

public final class AppsFlyerValidationResultCodec {
    private AppsFlyerValidationResultCodec()
    {
    }
    public static AppsFlyerValidationResult read(ByteBuffer b)
    {
        boolean success = GMExtWire.readBool(b);

        int error_code = GMExtWire.readI32(b);

        String error_message = GMExtWire.readString(b);

        String result_json = GMExtWire.readString(b);

        return new AppsFlyerValidationResult(success, error_code, error_message, result_json);
    }

    public static void write(GMExtWire.IByteWriter b, AppsFlyerValidationResult obj)
    {
        GMExtWire.writeBool(b, obj.success());

        GMExtWire.writeI32(b, obj.error_code());

        GMExtWire.writeString(b, obj.error_message());

        GMExtWire.writeString(b, obj.result_json());

    }
}