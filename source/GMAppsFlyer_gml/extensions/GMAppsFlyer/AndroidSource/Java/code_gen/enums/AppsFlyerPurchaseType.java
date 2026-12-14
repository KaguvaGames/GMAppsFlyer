// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum AppsFlyerPurchaseType
{
    Subscription((int)0),
    OneTimePurchase((int)1);

    private final int value;
    private AppsFlyerPurchaseType(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static AppsFlyerPurchaseType from(int v)
    {
        switch (v)
        {
            case 0:
                return AppsFlyerPurchaseType.Subscription;
            case 1:
                return AppsFlyerPurchaseType.OneTimePurchase;
            default:
                return null;
        }
    }
}