.PHONY: verify patchfile

asm: asm.c
	$(CC) -Wall -O0 -o asm asm.c

asm.c: src/LICENSE src/defs.h src/prototypes.h src/*.c
	cat src/LICENSE src/defs.h src/prototypes.h src/*.c > asm.c

src/prototypes.h: src/*.c
	make -C src prototypes.h

verify: asm
	./asm prodos.s "PRODOS-1point7-binary"

SRC =	AAA\ PRETTY\ FILES/MLI.SRC.REVISIONS.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.EQUATES.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.PROLDR.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.DEVSRCH.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.RELOC.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.GLOBALS.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.XDOSMLI.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.BFMGR.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.CREATE.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.FNDFIL.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.NEWFNDVOL.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.ALLOC.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.POSN.OPEN.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.READ.WRITE.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.CLOSE.EOF.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.DESTROY.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.DETREE.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.MEMMGR.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.DATATBLS.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.WRKSPACE.pretty \
	AAA\ PRETTY\ FILES/MLI.SRC.ROM.pretty

patchfile:
	cat $(SRC) > orig.s
	diff orig.s prodos.s > patchfile ; true
