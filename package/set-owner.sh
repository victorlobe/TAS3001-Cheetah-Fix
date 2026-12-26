#!/bin/sh
# Run in Terminal before building:  sudo sh set-owner.sh
# The package stores the permissions of every folder in Root, and Installer applies them to / and /Library.
# They must therefore match a stock 10.0 system.
PATH=/bin:/usr/bin:/sbin:/usr/sbin; export PATH
D="`dirname \"$0\"`"; R="$D/Root"
[ -d "$R/Library/SpeakerFix" ] || { echo "Root folder not found."; exit 1; }
[ "`whoami`" = root ] || { echo "Please run this with sudo."; exit 1; }
find "$R" -name .DS_Store -exec rm -f {} \;
chown root:admin "$R" "$R/Library" && chmod 1775 "$R" && chmod 775 "$R/Library" &&
chown -R root:wheel "$R/Library/SpeakerFix" && chmod 755 "$R/Library/SpeakerFix" "$R/Library/SpeakerFix/restore.sh" &&
chmod 644 "$R/Library/SpeakerFix/ReadMe.txt" || { echo "Could not set the owners."; exit 1; }
ls -laR "$R"
echo "OK, ready for PackageMaker."
