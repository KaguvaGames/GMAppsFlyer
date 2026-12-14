// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum AppsFlyerConsentValue
{
    Unknown((int)-1),
    No((int)0),
    Yes((int)1);

    private final int value;
    private AppsFlyerConsentValue(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static AppsFlyerConsentValue from(int v)
    {
        switch (v)
        {
            case -1:
                return AppsFlyerConsentValue.Unknown;
            case 0:
                return AppsFlyerConsentValue.No;
            case 1:
                return AppsFlyerConsentValue.Yes;
            default:
                return null;
        }
    }
}