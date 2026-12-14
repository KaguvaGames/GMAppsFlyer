// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum AppsFlyerStatus
{
    Ok((int)0),
    NotInitialized((int)-1),
    NotSupported((int)-2),
    InvalidArgument((int)-3),
    AlreadyInitialized((int)-4),
    NoActivity((int)-5),
    Busy((int)-6),
    Stopped((int)-7),
    SdkError((int)-100);

    private final int value;
    private AppsFlyerStatus(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static AppsFlyerStatus from(int v)
    {
        switch (v)
        {
            case 0:
                return AppsFlyerStatus.Ok;
            case -1:
                return AppsFlyerStatus.NotInitialized;
            case -2:
                return AppsFlyerStatus.NotSupported;
            case -3:
                return AppsFlyerStatus.InvalidArgument;
            case -4:
                return AppsFlyerStatus.AlreadyInitialized;
            case -5:
                return AppsFlyerStatus.NoActivity;
            case -6:
                return AppsFlyerStatus.Busy;
            case -7:
                return AppsFlyerStatus.Stopped;
            case -100:
                return AppsFlyerStatus.SdkError;
            default:
                return null;
        }
    }
}