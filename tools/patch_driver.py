#!/usr/bin/env python3
import struct,sys
if len(sys.argv)!=3: sys.exit(__doc__)
d=bytearray(open(sys.argv[1],'rb').read()); T=692  # file offset of __text
for a in (0x2cb4,0x2cd4,0x2d20,0x2d50):
    if len(d)<T+a+4 or struct.unpack_from('>I',d,T+a)[0]!=0x88bf00e1:   # lbz r5,0xe1(r31)
        sys.exit(f'unexpected code at {a:#x}, not the known driver version')
    struct.pack_into('>I',d,T+a,0x88bf00e2)                             # lbz r5,0xe2(r31)
open(sys.argv[2],'wb').write(d)
