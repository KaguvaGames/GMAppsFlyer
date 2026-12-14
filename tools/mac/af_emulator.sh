#!/bin/bash
# af_emulator.sh <apk> [commands file] [seconds]: run the demo's autotest APK on the Mac mini's Android emulator. Runs ON the Mac
# (copy it and the APK there). Takes its turn through ~/emu/.lock (as emu_run.sh does), installs, opens, waits for
# "done RESULT=" and then for the install conversion data (real key only, up to the time limit), takes a screenshot,
# runs the optional commands file (lines: "tap x y", "wait s", "shot name", "mark text", "home", "front") and writes
# ~/emu/com.kaguva.gmappsflyer/{log.txt,*.png}. The app is removed at the end.
# With a real key the SDK's debug log can hold the key: run redact_log.py on log.txt before keeping it.
export JAVA_HOME=~/tools/jdk17/Contents/Home ANDROID_HOME=~/Library/Android/sdk
A="$ANDROID_HOME/platform-tools/adb -s emulator-5554"; P=com.kaguva.gmappsflyer; L=~/emu/.lock; O=~/emu/$P
for i in $(seq 1 240); do mkdir $L 2>/dev/null && break; P0=$(cat $L/pid 2>/dev/null); [ -n "$P0" ] && ! kill -0 $P0 2>/dev/null && rm -rf $L; sleep 5; done
[ -d $L ] && [ ! -f $L/pid ] && echo $$ > $L/pid; [ "$(cat $L/pid 2>/dev/null)" = $$ ] || { echo "emulator busy"; exit 9; }
trap 'kill $LC 2>/dev/null; rm -rf $L' EXIT
bash ~/tools/emu_start.sh </dev/null >/dev/null 2>&1
rm -rf $O; mkdir -p $O
$A uninstall $P >/dev/null 2>&1; $A install -r -g "$1" 2>&1 | tail -1
$A logcat -c; $A logcat -v time > $O/log.txt & LC=$!
$A shell monkey -p $P -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
E=$(( $(date +%s) + ${3:-150} )); R="time limit"
while [ $(date +%s) -lt $E ]; do sleep 2
  $A shell pidof $P >/dev/null || { R="app gone"; break; }
  grep -q 'done RESULT=' $O/log.txt && grep -q 'autotest\]      conversion data' $O/log.txt && { R="result and conversion data"; break; }; done
sleep 3; $A exec-out screencap -p > $O/tests.png
[ -n "$2" ] && while read -r c a b; do case "$c" in
  tap) $A shell input swipe $a $b $a $b 180 </dev/null; sleep 1;;
  wait) sleep $a;;
  home) $A shell input keyevent KEYCODE_HOME </dev/null;;
  front) $A shell monkey -p $P -c android.intent.category.LAUNCHER 1 </dev/null >/dev/null 2>&1;;
  shot) $A exec-out screencap -p </dev/null > $O/$a.png;;
  mark) $A shell log -t AFMARK "'$a $b'" </dev/null;;
esac; done < "$2"
sleep 1; echo "end: $R"; $A shell am force-stop $P; $A uninstall $P >/dev/null
