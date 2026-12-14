// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum AppsFlyerDeepLinkStatus
{
    NotFound((int)0),
    Found((int)1),
    Error((int)2);

    private final int value;
    private AppsFlyerDeepLinkStatus(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static AppsFlyerDeepLinkStatus from(int v)
    {
        switch (v)
        {
            case 0:
                return AppsFlyerDeepLinkStatus.NotFound;
            case 1:
                return AppsFlyerDeepLinkStatus.Found;
            case 2:
                return AppsFlyerDeepLinkStatus.Error;
            default:
                return null;
        }
    }
}