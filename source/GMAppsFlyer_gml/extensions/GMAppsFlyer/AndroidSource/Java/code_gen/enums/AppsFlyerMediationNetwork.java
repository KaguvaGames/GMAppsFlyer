// ##### extgen :: Auto-generated file do not edit!! #####

package ${YYAndroidPackageName}.enums;

public enum AppsFlyerMediationNetwork
{
    GoogleAdMob((int)1),
    IronSource((int)2),
    ApplovinMax((int)3),
    Fyber((int)4),
    Appodeal((int)5),
    Admost((int)6),
    Topon((int)7),
    Tradplus((int)8),
    Yandex((int)9),
    Chartboost((int)10),
    Unity((int)11),
    ToponPte((int)12),
    Custom((int)13),
    DirectMonetization((int)14),
    GoogleAdManager((int)15),
    CloudX((int)16);

    private final int value;
    private AppsFlyerMediationNetwork(int v)
    {
        this.value = v;
    }
    public int value()
    {
        return this.value;
    }
    public static AppsFlyerMediationNetwork from(int v)
    {
        switch (v)
        {
            case 1:
                return AppsFlyerMediationNetwork.GoogleAdMob;
            case 2:
                return AppsFlyerMediationNetwork.IronSource;
            case 3:
                return AppsFlyerMediationNetwork.ApplovinMax;
            case 4:
                return AppsFlyerMediationNetwork.Fyber;
            case 5:
                return AppsFlyerMediationNetwork.Appodeal;
            case 6:
                return AppsFlyerMediationNetwork.Admost;
            case 7:
                return AppsFlyerMediationNetwork.Topon;
            case 8:
                return AppsFlyerMediationNetwork.Tradplus;
            case 9:
                return AppsFlyerMediationNetwork.Yandex;
            case 10:
                return AppsFlyerMediationNetwork.Chartboost;
            case 11:
                return AppsFlyerMediationNetwork.Unity;
            case 12:
                return AppsFlyerMediationNetwork.ToponPte;
            case 13:
                return AppsFlyerMediationNetwork.Custom;
            case 14:
                return AppsFlyerMediationNetwork.DirectMonetization;
            case 15:
                return AppsFlyerMediationNetwork.GoogleAdManager;
            case 16:
                return AppsFlyerMediationNetwork.CloudX;
            default:
                return null;
        }
    }
}