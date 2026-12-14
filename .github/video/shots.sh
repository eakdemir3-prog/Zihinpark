#!/bin/bash
# Tanıtım videosu için Türkçe ekran görüntüleri (geçici)
set -x
mkdir -p vshots
adb install -r app/build/outputs/apk/debug/app-debug.apk
PKG=com.eavisionlabs.zihinpark
ACT=$PKG/com.example.MainActivity
T="timeout 25"
$T adb shell settings put global sysui_demo_allowed 1
$T adb shell am broadcast -a com.android.systemui.demo -e command enter >/dev/null
$T adb shell am broadcast -a com.android.systemui.demo -e command clock -e hhmm 0941 >/dev/null
$T adb shell am broadcast -a com.android.systemui.demo -e command battery -e level 100 -e plugged false >/dev/null
$T adb shell am broadcast -a com.android.systemui.demo -e command network -e wifi show -e level 4 >/dev/null
$T adb shell am broadcast -a com.android.systemui.demo -e command notifications -e visible false >/dev/null
s() {
  $T adb shell am start -S -n $ACT --es zp_route "$2" --ez zp_skip_tutorial true --es zp_lang tr > /dev/null
  sleep ${3:-9}
  $T adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS > /dev/null
  sleep 1
  $T adb exec-out screencap -p > "vshots/$1.png"
}
$T adb shell am start -S -n $ACT --ez zp_skip_tutorial true --es zp_lang tr; sleep 25
s home tab_home 12
s games tab_games 10
s path levels/block_blast 10
s path2 levels/sudoku 9
for g in block_blast neon_match color_sort neon_connect jigsaw_puzzle sudoku maze_escape arrow_escape number_merge logic_detective word_hunt number_chain nonogram pattern_master; do
  s "g_$g" "play/$g/3" 10
done
s wow wow/1 12
s lingo lingo/1 10
ls -la vshots
