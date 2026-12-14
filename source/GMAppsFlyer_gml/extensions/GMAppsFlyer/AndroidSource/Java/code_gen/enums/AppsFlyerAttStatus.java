// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum AppsFlyerAttStatus
{
    Unavailable((int)-1),
    NotDetermined((int)0),
    Restricted((int)1),
    Denied((int)2),
    Authorized((int)3);

    private final int value;
    private AppsFlyerAttStatus(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static AppsFlyerAttStatus from(int v)
    {
        switch (v)
        {
            case -1:
                return AppsFlyerAttStatus.Unavailable;
            case 0:
                return AppsFlyerAttStatus.NotDetermined;
            case 1:
                return AppsFlyerAttStatus.Restricted;
            case 2:
                return AppsFlyerAttStatus.Denied;
            case 3:
                return AppsFlyerAttStatus.Authorized;
            default:
                return null;
        }
    }
}