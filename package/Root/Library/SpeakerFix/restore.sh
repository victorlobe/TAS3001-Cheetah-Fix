#!/bin/sh
# Puts Apple's original audio driver back. Run in Terminal:  sudo sh /Library/SpeakerFix/restore.sh
PATH=/bin:/usr/bin:/sbin:/usr/sbin; export PATH
D="`dirname \"$0\"`"
VOL="`cd \"$D/../..\" && pwd`"; [ "$VOL" = "/" ] && VOL=""
F="$VOL/System/Library/Extensions/AppleOnboardAudio.kext/Contents/PlugIns/AppleTexasAudio.kext/Contents/MacOS/AppleTexasAudio"
B="$D/AppleTexasAudio.orig"
ORIG="443581220 55032"
FIXED="3153956086 55032"
CUR="`cksum < \"$F\"`"
[ "$CUR" = "$ORIG" ] && { echo "The original driver is already installed."; exit 0; }
[ "$CUR" = "$FIXED" ] || { echo "Unknown driver version ($CUR), nothing changed."; exit 1; }
[ "`cksum < \"$B\"`" = "$ORIG" ] || { echo "Backup is missing or damaged, nothing changed."; exit 1; }
cp "$B" "$F.new" && chown root:wheel "$F.new" && chmod 644 "$F.new" && [ "`cksum < \"$F.new\"`" = "$ORIG" ] && mv -f "$F.new" "$F" || { rm -f "$F.new"; echo "Could not restore the driver (did you use sudo?)."; exit 1; }
sync
echo "Original driver restored. Please restart."
