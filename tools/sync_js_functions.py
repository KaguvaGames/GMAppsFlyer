"""Mirrors the functions of GMAppsFlyer.ext (written by extgen) into the HTML5 file GMAppsFlyer.js of GMAppsFlyer.yy,
with externalName gmaf_js_<function name without leading underscores> and kind 5 (JavaScript).
Run it after every extgen run (extgen only fills the .ext file's list):

    python tools/sync_js_functions.py

It also checks that GMAppsFlyer.js defines every gmaf_js_ function the .yy names, and nothing more.
"""
import copy, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXT = os.path.join(ROOT, "source", "GMAppsFlyer_gml", "extensions", "GMAppsFlyer")
YY = os.path.join(EXT, "GMAppsFlyer.yy")
JS = os.path.join(EXT, "GMAppsFlyer.js")

text = open(YY, encoding="utf-8").read()
d = json.loads(re.sub(r",(\s*[}\]])", r"\1", text))
ext = next(f for f in d["files"] if f["filename"] == "GMAppsFlyer.ext")
js = next(f for f in d["files"] if f["filename"] == "GMAppsFlyer.js")

funcs = []
for f in ext["functions"]:
    g = copy.deepcopy(f)
    g["externalName"] = "gmaf_js_" + f["name"].lstrip("_")
    g["kind"] = 5
    funcs.append(g)
names = {f["name"] for f in funcs}
assert "__GMAppsFlyer_invocation_handler" in names, "the .ext has no __GMAppsFlyer_invocation_handler (run extgen first)"
js["functions"] = funcs

defined = set(re.findall(r"^function (gmaf_js_\w+)\(", open(JS, encoding="utf-8").read(), re.M))
wanted = {f["externalName"] for f in funcs}
missing, extra = sorted(wanted - defined), sorted(defined - wanted)
if missing or extra:
    sys.exit("GMAppsFlyer.js does not match the extension:\n  missing: %s\n  extra: %s" % (missing, extra))

open(YY, "w", encoding="utf-8", newline="\n").write(json.dumps(d, indent=2))
print("ok", len(funcs), "functions mirrored into GMAppsFlyer.js")
