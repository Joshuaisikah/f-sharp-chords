#!/usr/bin/env bash
# Rebuilds ~/Documents/FSharpChords.apk from the current cheat sheet. Usage: build-apk.sh <versionCode>
set -e
VC=${1:?versionCode}
SDK=~/Android/Sdk; BT=$SDK/build-tools/36.0.0; JAR=$SDK/platforms/android-36/android.jar
SRC="$(dirname "$(readlink -f "$0")")/android"; B=$(mktemp -d)
cp -r $SRC/. $B/; mkdir -p $B/assets $B/classes
cp "$SRC/../index.html" $B/assets/index.html
sed -i "s/android:versionCode=\"[0-9]*\" android:versionName=\"[^\"]*\"/android:versionCode=\"$VC\" android:versionName=\"1.$VC\"/" $B/AndroidManifest.xml
cd $B
$BT/aapt2 compile --dir res -o res.zip
$BT/aapt2 link -o unsigned.apk -I $JAR --manifest AndroidManifest.xml -R res.zip -A assets --auto-add-overlay
javac --release 11 -classpath $JAR -d classes src/local/fsharpchords/MainActivity.java 2>/dev/null
$BT/d8 --release --min-api 24 --lib $JAR --output . $(find classes -name '*.class')
python3 -I -c "import zipfile; z=zipfile.ZipFile('unsigned.apk','a'); z.write('classes.dex','classes.dex'); z.close()"
$BT/zipalign -p -f 4 unsigned.apk aligned.apk
$BT/apksigner sign --ks ~/.android/chord-app.keystore --ks-key-alias chords --ks-pass file:$HOME/.android/chord-app.keystore.pass --out ~/Documents/FSharpChords.apk aligned.apk 2>/dev/null
rm -rf $B
echo "built ~/Documents/FSharpChords.apk (version 1.$VC)"
