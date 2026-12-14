# Writes extensions/GMAppsFlyer/GMAppsFlyer.yy (everything but the function lists, which extgen patches in, and the
# HTML5 file's function list, which tools/sync_js_functions.py fills from the native list). Run once / when the
# options or injections change; keeps the function lists already in the file.
import json, os, re, sys, uuid
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
YY = os.path.join(ROOT, "source", "GMAppsFlyer_gml", "extensions", "GMAppsFlyer", "GMAppsFlyer.yy")

def load(p):
    t = open(p, encoding="utf-8").read()
    return json.loads(re.sub(r",(\s*[}\]])", r"\1", t))

old = load(YY) if os.path.exists(YY) else {}
old_funcs = {f.get("filename"): f.get("functions", []) for f in old.get("files", [])}
old_guids = {o["name"]: o.get("guid") for o in old.get("options", [])}

def opt(name, kind, default, display, desc, items=None):
    return {"$GMExtensionOption": "", "%Name": name, "defaultValue": default, "description": desc,
            "displayName": display, "exportToINI": False, "extensionId": None,
            "guid": old_guids.get(name) or str(uuid.uuid4()), "hidden": False, "listItems": items or [],
            "name": name, "optType": kind, "resourceType": "GMExtensionOption", "resourceVersion": "2.0"}

# optType: 0 bool, 1 number, 2 string, 5 label
options = [
    opt("__label_keys", 5, "KEYS (leave empty in a public repository; appsflyer_init can take them instead)", "", ""),
    opt("DevKey", 2, "", "Dev key", "AppsFlyer dashboard > App settings > Dev key (Android and iOS). Used when appsflyer_init gets \"\"."),
    opt("iOSAppId", 2, "", "iOS Apple app id", "The numeric App Store id of the iOS app (\"123456789\"). Used when appsflyer_init gets \"\"."),
    opt("WebDevKey", 2, "", "Web dev key (HTML5)", "The Web dev key of your AppsFlyer brand bundle (PBA). HTML5 only."),
    opt("__label_ios", 5, "iOS", "", ""),
    opt("iOSTrackingText", 2, "Your data will be used to measure which ads brought you to this game.", "ATT prompt text",
        "NSUserTrackingUsageDescription: the text of Apple's tracking prompt (appsflyer_request_att)."),
    opt("__label_links", 5, "DEEP LINKS (OneLink)", "", ""),
    opt("EnableAppLinks", 0, "False", "Enable OneLink app links",
        "Adds the Android App Links intent filter and the iOS associated domain for OneLinkHost."),
    opt("OneLinkHost", 2, "yourgame.onelink.me", "OneLink host", "Your OneLink domain (or a branded one): yourgame.onelink.me"),
    opt("OneLinkPathPrefix", 2, "/abcd", "OneLink path prefix (Android)", "The OneLink template id with a slash: /abcd"),
    opt("EnableUriScheme", 0, "False", "Enable URI scheme", "Adds a custom URI scheme (UriScheme://) on Android and iOS."),
    opt("UriScheme", 2, "yourgame", "URI scheme", "Lower-case scheme without ://"),
]

E = "${YYEXTOPT_GMAppsFlyer_"
android = f"""<YYAndroidGradleDependencies>
    implementation 'com.appsflyer:af-android-sdk:7.0.4'
    implementation 'com.android.installreferrer:installreferrer:2.2'
</YYAndroidGradleDependencies>
<YYAndroidManifestActivityInject>
<toExpand condition='{E}EnableAppLinks}}'>
            <intent-filter android:autoVerify="true">
                <action android:name="android.intent.action.VIEW" />
                <category android:name="android.intent.category.DEFAULT" />
                <category android:name="android.intent.category.BROWSABLE" />
                <data android:scheme="https" android:host="{E}OneLinkHost}}" android:pathPrefix="{E}OneLinkPathPrefix}}" />
            </intent-filter>
</toExpand>
<toExpand condition='{E}EnableUriScheme}}'>
            <intent-filter>
                <action android:name="android.intent.action.VIEW" />
                <category android:name="android.intent.category.DEFAULT" />
                <category android:name="android.intent.category.BROWSABLE" />
                <data android:scheme="{E}UriScheme}}" />
            </intent-filter>
</toExpand>
</YYAndroidManifestActivityInject>
"""
ios = f"""<YYIosPlist>
<key>NSUserTrackingUsageDescription</key>
<string>{E}iOSTrackingText}}</string>
<toExpand condition='{E}EnableUriScheme}}'>
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>{E}UriScheme}}</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>{E}UriScheme}}</string>
        </array>
    </dict>
</array>
</toExpand>
</YYIosPlist>
<YYIosEntitlements>
<toExpand condition='{E}EnableAppLinks}}'>
<key>com.apple.developer.associated-domains</key>
<array>
    <string>applinks:{E}OneLinkHost}}</string>
</array>
</toExpand>
</YYIosEntitlements>
"""

# AppsFlyerLib 7.x is partly Swift and static: the game's Xcode project has no Swift file of its own, so the linker
# needs the Swift runtime's folders (else "__swift_FORCE_LOAD_$_swiftCompatibility56" and the like are missing).
# GameMaker pastes this text as it is into the OTHER_LDFLAGS list of the Xcode project (project.pbxproj), so each flag
# is quoted and separated by commas: unquoted, $(...) makes the project unreadable.
MAC_LINKER_FLAGS = '"-ObjC", "-L$(TOOLCHAIN_DIR)/usr/lib/swift/$(PLATFORM_NAME)", "-L$(SDKROOT)/usr/lib/swift"'

def fw(name, weak=False):
    return {"$GMExtensionFrameworkEntry": "", "%Name": name, "embed": 0, "name": name,
            "resourceType": "GMExtensionFrameworkEntry", "resourceVersion": "2.0", "weakReference": weak}

def proxy(name, mask):
    return {"$GMProxyFile": "", "%Name": name, "name": name, "resourceType": "GMProxyFile",
            "resourceVersion": "2.0", "TargetMask": mask}

def efile(filename, kind, copy, final="", proxies=None):
    return {"$GMExtensionFile": "v1", "%Name": "", "constants": [], "copyToTargets": copy, "filename": filename,
            "final": final, "functions": old_funcs.get(filename, []), "init": "", "kind": kind, "name": "",
            "origname": "", "ProxyFiles": proxies or [], "resourceType": "GMExtensionFile",
            "resourceVersion": "2.0", "uncompress": False, "usesRunnerInterface": False}

d = {
 "$GMExtension": "", "%Name": "GMAppsFlyer",
 "androidactivityinject": None, "androidclassname": "GMAppsFlyer", "androidcodeinjection": android,
 "androidinject": None, "androidmanifestinject": None,
 "androidPermissions": ["android.permission.INTERNET", "android.permission.ACCESS_NETWORK_STATE",
                        "com.google.android.gms.permission.AD_ID"],
 "androidProps": True, "androidsourcedir": "", "author": "", "classname": "GMAppsFlyer",
 "copyToTargets": -1,
 "description": "AppsFlyer mobile attribution for GameMaker (Android SDK 7.0.4, iOS SDK 7.1.0, Web SDK PBA)",
 "exportToGame": True, "extensionVersion": "1.0.0",
 "files": [
   efile("GMAppsFlyer.ext", 4, 3035426181059969230, proxies=[
       proxy("GMAppsFlyer.dll", 6), proxy("libGMAppsFlyer.dylib", 1), proxy("libGMAppsFlyer.so", 7)]),
   efile("GMAppsFlyer.js", 5, 32),
 ],
 "gradleinject": None, "hasConvertedCodeInjection": True, "helpfile": "", "HTML5CodeInjection": "",
 "html5Props": True, "IncludedResources": [], "installdir": "",
 "iosCocoaPodDependencies": "", "iosCocoaPods": "", "ioscodeinjection": ios, "iosdelegatename": "",
 "iosplistinject": "", "iosProps": True,
 "iosSystemFrameworkEntries": [fw("AdSupport.framework"), fw("AppTrackingTransparency.framework", True),
                               fw("AdServices.framework", True), fw("StoreKit.framework"),
                               fw("Security.framework"), fw("SystemConfiguration.framework")],
 "iosThirdPartyFrameworkEntries": [fw("GMAppsFlyer.xcframework"), fw("AppsFlyerLib.xcframework")],
 "license": "MIT", "maccompilerflags": "", "maclinkerflags": MAC_LINKER_FLAGS, "macsourcedir": "",
 "name": "GMAppsFlyer", "options": options, "optionsFile": "options.json", "packageId": "", 
 "parent": {"name": "GMAppsFlyer", "path": "folders/GMAppsFlyer.yy"},
 "productId": "", "resourceType": "GMExtension", "resourceVersion": "2.0", "sourcedir": "",
 "supportedTargets": -1, "tvosclassname": None, "tvosCocoaPodDependencies": "", "tvosCocoaPods": "",
 "tvoscodeinjection": "", "tvosdelegatename": None, "tvosmaccompilerflags": "", "tvosmaclinkerflags": "",
 "tvosplistinject": None, "tvosProps": False, "tvosSystemFrameworkEntries": [], "tvosThirdPartyFrameworkEntries": [],
}
open(YY, "w", encoding="utf-8", newline="\n").write(json.dumps(d, indent=2))
print("wrote", YY)
