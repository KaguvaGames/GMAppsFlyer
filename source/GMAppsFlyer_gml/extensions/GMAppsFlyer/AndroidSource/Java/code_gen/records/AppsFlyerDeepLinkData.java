// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.records;

import ${YYAndroidPackageName}.GMExtWire;
import ${YYAndroidPackageName}.GMExtWire.GMValue;
import ${YYAndroidPackageName}.codecs.*;

import java.nio.ByteBuffer;

public record AppsFlyerDeepLinkData(int status, String error_message, boolean is_deferred, String deep_link_value, String media_source, String campaign, String campaign_id, String match_type, String af_sub1, String af_sub2, String af_sub3, String af_sub4, String af_sub5, String data_json) implements GMExtWire.ITypedStruct
{
    public static final int CODEC_ID = 2;
    @Override
    public void encode(GMExtWire.IByteWriter b)
    {
        AppsFlyerDeepLinkDataCodec.write(b, this);
    }
}
