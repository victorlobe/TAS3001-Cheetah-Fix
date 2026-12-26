TAS3001 Cheetah Fix
===================
Mac OS X 10.0 mutes the internal speakers of the iMac G4:
AppleTexasAudio 1.1 switches the speaker amplifier with the wrong polarity.
The installer corrected 4 bytes in the driver that was already on this Mac.

The original driver is kept in this folder as AppleTexasAudio.orig.
To put it back, open Terminal and type:

    sudo sh /Library/SpeakerFix/restore.sh

Then restart.

Only tested on an iMac G4 15-inch (early 2002, PowerMac4,2).
