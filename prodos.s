; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  REVISIONS
; ####################################################################################################

                SBTL         'MLI Revision History'
******************************************************************
*                                                                *
*                       C A U T I O N S                          *
*                                                                *
* 1.  In the language card area, the $D000 areas overlay.  To    *
*     determine which bank is in requires that the main bank     *
*     has a CLD instruction ($D8) at location $D000 and the      *
*     alternate bank must not.                                   *
*                                                                *
* 2.  Location $E000 is used to determine the state of ROM vs.   *
*     language card.  Therefore, the values of $E000 in the MLI  *
*     and in the ROM MUST differ.                                *
*                                                                *
* 3.  In the file MEMMGR, the routines CALLDISP, RAMDRVR and     *
*     DOBUS each must access the other $D000 bank.  Therefore,   *
*     they MUST reside ABOVE $E000 in the language card area.    *
*                                                                *
* 4.  In order to tell the difference between a Disk II with a   *
*     DEVID of 0 and a Ram-based driver with a DEVID of 0, the   *
*     Disk II routines MUST start on a page boundary and the     *
*     ram-based driver caller (routine RAMDRVR in file MEMMGR)   *
*     MUST NOT start on a page boundary.                         *
*                                                                *
* 5.  In the ram disk driver (file RAM), the byte that assembles *
*     into location $FF58 MUST be a $60 (RTS) so that the usual  *
*     routine to determine an I/O card's slot (by JSR $FF58)     *
*     will still work even if the Language card is switched in.  *
*                                                                *
* 6.  RWTS calling routine at $FF90 is hard coded at that        *
*     address.  If /RAM driver moves or expands, the routine     *
*     must be moved and the dummy RWTS entry routine in XDOSMLI  *
*     must be changed.                                           *
*                                                                *
* 7.  If the ram disk driver is to be moved (to make room more   *
*     code), the value of the symbol Srce must be updated to     *
*     reflect the change.  It is found in the file 'RAM' and     *
*     should point to where the basic builder 'build.prodos'     *
*     loads the RAM driver into memory.                          *
*                                                                *
* 8.  Any changes in the size of PRODOS/8 must be accompanied    *
*     by changes in P/16 load information... the size is hard    *
*     coded there.                                               *
*                                                                *
* 9.  WARNING!  There are at least four absolute patches in p8   *
*     from pquit and p16.  (1) Pquit "CallDisp" about p8 FCE3    *
*     (2) P16 ChangePath "TOTENT" about p8 FE8A                  *
*     (3) P16 Entry/IsItOpen about p16 96fc about p8 EFA3        *
*     "TSTOPEN"  (4) Pquit's PLOADER direct patch into p8's      *
*     block READ/WRITE dispatch "godev"                          *
*     All of these must be looked at if there are any changes to *
*     p8.                                                        *
*                                                                *
******************************************************************
                PAGE
******************************************************************
*
* NOTE: After each revision is made, the splash screen and the value
*       of KVERSION in the Global Page must be updated to reflect the
*
* Ver 1.0 - Written by J.R. Huston
*         - Updated and released by Dale M. Arends, Dec. 1983
*
* Ver 1.0.1 - by Dale M. Arends, January 1, 1984
*         1.  Bug in status call when testing write protect fixed.
*               (File: READ.WRITE)
*
* Ver 1.0.1A01 - Dale M. Arends, January 20, 1984
*         2.  Force FLUSH of FCB after EOF cutback.
*               (File: CLOSE.EOF)
*
* Ver 1.0.2 - Dale M. Arends, February 7, 1984
*         3.  Replace LDAs with BITs in Interrupt entry area of
*             Global page so it won't destroy Accumulator.
*               (Files: GLOBALS)
*         4.  Fixed bug in Disk core routines so that motor is
*             certain to shut off after recal on an error.
*               (File: XRW1)
*
* Ver 1.0.2A01 - Dale M. Arends, February 13, 1984
*         5.  Rearranged MLI layout within Language Card.
*               (All Files Affected)
*         6.  Rearranged entry to XRW routines to make room for
*             a CLD as first byte.  This is necessary since XRW
*             routines are now at $D000 and the CLD flags bank as
*             Main $D000 space.  Also added check for valid call
*             number (0-3).  (Both XRW files affected.)
*
* Ver 1.0.2A02 - Dale M. Arends, April 4, 1984
*         7.  Rewrote machine ID routine to allow for Phylums of
*             machines.    Ranges:  0n - //c
*                                   4n - ???
*               (File: PROLDR)      8n - ???
*                                   En - //e
*
*         8.  Removed support for boot in 48K machines.
*               (File: PROLDR)
*
* Ver 1.1XA01 - Dale M. Arends, May 3, 1984
*         9.  Modified Interrupt routine to allow for new ROMs in //c
*             and //e machines.
*               (Files: PROLDR, EQUATES, GLOBALS, XDOSMLI)
*        10.  Removed check for OS version number in file OPEN routine.
*               (File: POSN.OPEN)
*        11.  Incremented KVERSION number in Global page.
*               (Files: GLOBALS)
*        12.  Modified DEVSRCH routine to correctly reflect the
*             presence of any 80-col card following established
*             signature byte protocol.
*               (File: DEVSRCH)
*
* Ver 1.1XA02 - Dale M. Arends, May 11, 1984
*        13.  Added routine to allow for firmware in slot 3 to be
*             enabled. In //e, internal $C300 firmware is enabled
*             if no ROM in slot 3.  This is necessary for interrupts
*             and BRKs to work.  NOTE: any ROMs in slot 3 MUST support
*             the 80-column interrupt and BRK entry points or an
*             interupt or BRK will cause a system hang.
*               (File: PROLDR)
*        14.  Added routine to turn off all disk motor phases prior
*             to SEEKing a track on a Disk II call.
*               (File: XRW2)
*
* Ver 1.1XA02 renamed Ver 1.1 - Dale M. Arends, June 14, 1984
*
* Ver 1.1 - by Dale M. Arends (New date in splash screen 7-19-84)
*        15.  Added routine for accessing user installed drivers
*             located in AUX Language Card.
*               (Files: PROLDR, MEMMGR)
* Ver 1.1 - by Dale M. Arends (New date in splash screen 08-17-84)
*        16.  Added work-around for bug when accessing /RAM after it
*             has been removed from DEVLST.
*               (File: NEWFNDVOL)
*        17.  Reduced the RAM DISK by 1 block to protect the interrupt
*             vector area of the Aux Language Card.  Interrupt vectors
*             installed in the Aux Language Card at boot time.
*               (File: RAM, PROLDR)
*
* Ver 1.1.1 - by Dale M. Arends (New date in splash screen 9-18-84)
*        18.  Fixed routine in RSETPHSE to map into Drive 1.
*               (File: XRW2)
*        19.  Rewrote Machine ID routine to give I/O precedence to
*             an identifiable 80-column card in Slot 3.
*               (File: PROLDR)  (See #12 above.)
*
* Ver 1.2XA01 - by Dale M. Arends - 10/3/84
*        20.  Added MLI Call for AppleBus and driver calling code.
*              (Files: EQUATES, PROLDR, XDOSMLI, MEMMGR, DATATBLS)
*        21.  Fixed bug in error return of Ram Disk Driver.
*              (File: RAM)
*        22.  Assigned a SYSTEM ERROR when error occurs in deallocating
*             blocks from a TREE file.
*              (File: DETREE)
*        23.  Fixed bug in zeroing of a VCB when trying reallocating
*             a previously used VCB.
*              (File: NEWFNDVOL)
*        24.  Modified Loader to automatically install up to 4 drives if
*             the Smart Driver follows the defined $CnFE bit protocol.
*              (File: DEVSRCH)
*        25.  Modified MLI entry routines to disable interrupts until
*             after MLIACTV flag is set and CMDADR is set up.
*             (Note: change is not noted in source code.)
*              (Files: GLOBALS, XDOSMLI)
*
* Ver 1.2XA02 - Lost in the Wilds of the San Jose Triangle.
*        (Go to the Bermuda Triangle and turn left.)
*
* Ver 1.2XA03 - by Dale M. Arends - 1/24/85
*        26.  Modified Dispatcher to treat the DELETE key as a
*              Back Space (Left Arrow).
*              (File: SEL)
*
* Ver 1.2XA04 - by Dale M. Arends - 1/28/85
*        27.  Modified splash screen to reflect version control loss.
*              (File: DEVSRCH)
*
* Ver 1.2XA05 - by Kerry Laidlaw - 2/11/85
*        28.  Modified the ONLINE call to zero out a VCB corresponding
*             to a disconnected device.  Previously if a user followed
*             our method on disconnecting a device by removing the
*             volume's device number in the device list, and removing
*             the device handler's address from the device vector table,
*             ProDOS never removed the corresponding VCB entry.  Now
*             in addition to the above, the user can then issue a
*             specific ONLINE call to the user disconnected device.  A
*             no device connected error ($28) will be returned in the
*             accumulator, but the VCB will be taken off line.
*              (File: BFMGR)
*
* Ver 1.2XA06 - by Kerry Laidlaw - 3/20/85
*        29.  Fixed bug in PROLDR file that did not swap back correct
*             bank.
*              (File:PROLDR)
*        30.  Added the "real" AppleTalk drivers that will reside in
*             bank 2, $D400-$DFFF, in the Main Language Card.
*              (File:BUS)
*
* Ver 1.2xa08 - by Kerry Laidlaw - 5/15/85
*        31.  Updated Copyright Notices in source & in splash screen.
*              (Files:MLI,GLOBALS)
*        32.  Set KVERSION byte in global page to $82.  This version
*             ID byte is interpreted as follows:
*                The low 7 bits contain the ProDOS version number.
*                The high bit is set if this version of ProDOS
*                supports AppleTalk.
*              (Files:GLOBALS)
*        33.  Removed 4 drive install code (see #24 above) to prevent
*             problems with applications.  Some applications would
*             interpret unit numbers as mapping to physical slots.  Thus
*             even though unit numbers may only have a logical mapping,
*             these applications would assume a disk card is in the
*             physical slot.  Therefore if an I/O card is in that slot,
*             the application wouldn't look for it.
*              (File:DEVSRCH)
*
*        34.  Commented out one to many pla's from the dispatcher
*             calling routine.
*              (File:MEMMGR)
*
*        35.  Added an unclaimed (spurious) interrupt handler. It allows
*             255 unclaimed interrupts before going to system death.
*              (File:XDOSMLI)
*
*        36.  Removed low res mode evocation when displaying system
*             death messages.  (It was buggy to begin with and it saves
*             me 6 bytes:lda c083,lda c086).
*             Also removed ability to display system death message
*             without '-ERR xx' as part of the message.  This was done
*             to save space.  The system itself never used this ability
*             and hopefully no one else did either....
*              (Files:XDOSMLI,DATATBLS)
*
*        37.  Since the JSPARE vector in the global page was the only
*             vector to the SYS.RTS routine which will halt the system
*             with an 'INSERT SYSTEM DISK AND RESTART' message), and
*             JSPARE is overwritten by the loader with the dispatcher
*             calling vector, the 6 bytes starting at the SYS.RTS label
*             are now considered free space.
*              (File:GLOBALS)
*
*        38.  Deleted needless code that relocated Atalk drivers twice.
*             Also modified parameters that relocate interrupt file
*             MLI.3.
*              (File:PROLDR)
*
* Ver 1.2xa09 - by Kerry Laidlaw - 5/30/85
*        39.  Fixed bug in dispatcher that would trash screen holes
*             when code is called while in 80 column mode.  (Previously
*             HOME was called without the window size being updated to
*             a 40 column size.  Therefore the wrong BASCALC's were
*             done and zap!).  Now, I call SETTXT before calling home
*             which will set text mode and a 40 column window.
*             I also commented out a lda #0 to reclaim needed space.
*              (File:SEL)
*
*        40.  Made code that zeroed user's index block in his I/O
*             buffer into a subroutine.  Saved 8 bytes.
*              (Files:READ.WRITE,POSN.OPEN)
*
*        41.  Set a flag in the DELETE code to signal the DETREE routine
*             NOT to zero index blocks upon deallocation.  This was done
*             so developers could write file recovery routines.
*              (Files:DESTROY,DETREE,WRKSPACE)
*
* Ver 1.2xa10 - by Kerry Laidlaw - 6/4/85
*        42.  Replaced two lda's and bit's with one sta to hit the bank
*             switches (c083,c08b).  Note: I am counting on the fact
*             that once into ProDOS, the LC is already in a r/w state.
*             Thereafter, you only have to hit the bank switch once to
*             switch banks and maintain a r/w state in the new bank.
*             Also note that this was done to preserve zero flag status
*             upon return from the network drivers.  The previous BIT's
*             would destroy that status.
*              (File:MEMMGR)
*
*        43.  Forced the /RAM driver to return zeros on block read
*             requests to block 7, and do nothing on block writes to
*             block 7.  Previously, a block write to block 7 (an
*             operation that is invalid anyway), would bomb out into
*             the monitor.  Read and writes to blocks 0,1,4,5,6, and
*             now 7 are all treated in this manner.
*              (File:RAM)
*
* Version 1.2xa11 - by Kerry Laidlaw 6/12/85
*        44.  Removed disabling of interrupts from loader.  Therefore
*             the whether the processor allows interrupts or not is
*             left up to the monitor.
*              (File:DEVSRCH)
*
* Version 1.2xa12 - by Kerry Laidlaw 6/21/85
*        45.  Initialized main stack to $ff and set up $101 in Aux
*             memory (if it is there) to $ff so programs using the
*             aux stack will be started off correctly.
*              (File:PROLDR)
*
*        46.  Fixed 2 bugs in XDOSMLI file:
*             1) After processor is pulled to re-enable interrupts,
*                a CLD is now done to keep out of decimal mode.
*             2) Turning "off" MLIACTIVE flag is now done correctly
*                with an ASL after and initial ROR instead of the
*                original LSR.
*
* New version id for fear of version confusion 12/13/85...
* Version 1.2 exp 01 - by Kerry Laidlaw 12/13/85
*        47.  The OPEN call will now return error $4B (unsupported or
*             incorrect storage type) instead of $4A (incompatible file
*             format for this version) when determining if it is legal
*             to open a file of a particular storage type.
*               (File: POSN.OPEN)
*
* Version 1.2 exp 02 - by Kerry Laidlaw 2/3/86
*        48.  Splash screen now shows "PRODOS 8" instead of "PRODOS".
*             Fixed a bug in the read call that would return the
*             incorrect number of bytes transferred when newline was
*             enabled.  If the requested number of bytes was greater
*             than $00FF, AND the number of bytes in the file AFTER the
*             newline character was READ was a multiple of $100, then
*             the number of bytes reported transferred by ProDOS was
*             equal to the correct number of transferred bytes + $100.
*               (Files: DEVSRCH, READ.WRITE)
*
*        49.  Removed fix from rev #41 that prevented index blocks
*             from being zeroed after files were deleted.
*              (Files: DESTROY, DETREE, WRKSPACE)
*
*        50.  Added new clock driver to read the Cortland builtin clock.
*             The loader will now check for a Cortland to decide which
*             clock driver (slot or built-in) to install.
*             Stopped messing with slot 3 rom space if running on a
*             Cortland.  The Control Program lets the user determine
*             internal vs. external slot space.
*             Also commented out bus references in equates file, since
*             it has now been decided that there be no Appletalk drivers
*             in this version of ProDOS8.
*              (Files: EQUATES, PROLDR, CCLOCK)
*
* Version 1.2 exp 03 - by Kerry Laidlaw 2/20/86
*        51.  Updated slot clock driver's year lookup table.
*             The year can now be calculated thru 1991.
*              (File: TCLOCK)
*
* Version 1.2 exp 04 - by Kerry Laidlaw 3/07/86
*        52.  Updated Cortland clock driver to adjust to new
*             miscellaneous toolset call number.
*
* Version 1.2 exp 05 - by Kerry Laidlaw 3/13/86
*        53.  Updated DEVSRCH to special case a Smartport card
*             in slot 5 to allow 4 Smartport units. Driver entry
*             addresses for these Smartport units would be placed in
*             the ProDOS global page's slot 5 and slot 2 driver vectors.
*             ProDOS unit numbers $50 & $D0 (slot 5, drives 1 and 2)
*             will correspond to Smartport units 1 and 2.  ProDOS unit
*             numbers $20 and $A0 (Slot 2 drives 1 and 2), will
*             correspond to Smartport units 3 and 4.
*              (File: DEVSRCH)
*
* Version 1.2 exp 06 - by Kerry Laidlaw 04/03/86
*        54.  Updated Smartport unit special casing (see rev note #53)
*             to ensure the extra two unit numbers to have a $B in
*             the low nibble so the FILER won't have any problems
*             with formatting.  Also set version id byte (KVERSION) in
*             global page to $02 representing version 1.2.
*              (Files: DEVSRCH, GLOBALS)
*
* Version 1.2 D1 - by Kerry Laidlaw 06/22/86
*        55.  Crunched the dispatcher code to make room so the correct
*             soft switches and monitor routines could be called to
*             go to 40 columns and display text.
*              (File: SEL)
*
*        56.  Added feature to loader that will load and JSR to the
*             file "ATINIT" in the booting volume's root directory.
*             If the file is not found, no error is reported, and
*             the ".SYSTEM" file is executed as normal.  But if an
*             I/O error other than file not found is encountered
*             or if the file type is not the ATINIT type of $f8
*             while loading "ATINIT", a fatal error is displayed.
*              (File: PROLDR)
*
*        57.  Added an alternate loader entry point.
*             The new entry is at $2003 and is intended to be called
*             be called only by the network boot code when booting
*             over the net, and by ProDOS 16 v1.0 on the Apple //-16.
*             The loader through this entry point will
*             NOT load the ATINIT file and will NOT load the
*             .SYSTEM file.  It will set up ProDOS and RTS back
*             to the caller to this entry point.
*             Because of this feature, the initialization of the
*             stack done in rev Note #45, was taken out....
*              (File: PROLDR)
*
*        58.  Added code to set MACHID byte to indicate a clock
*             was present when ProDOS is run on an Apple //-16.
*              (File: PROLDR)
*
* Version 1.2A1 - by Kerry Laidlaw 06/30/86
*        59.  ATINIT file official file type now checked for is
*             $E2.
*              (File: PROLDR)
*
* Version 1.2A2 - by Mike Askins   08/25/86
*        60.  The device searching process has changed.  SmartPort
*             devices are only installed if they exist and Disk //s
*             are placed in the device list so that they have the
*             lowest priority in device scans.  This should regularize
*             device numbering and naming in ProDOS/16.  Note that this
*             change caused the loader to grow by 256 bytes, and
*             everything beyond devsrch is moved by one page.
*              (File: DEVSRCH)
*
* Version 1.2B1 - by Mike Askins   08/25/86
*        61.  The loader now passes a flag to Cortland at $FEFF to
*             indicate that we're running on a Cortland.  At system
*             death, if we're on a Cortland, a zero is stuffed into
*             $C029 disabling super hires so that the user can see the
*             system death message.
*              (Files: PROLDR, XDOSMLI, WRKSPACE)
*
*        62.  A parameter os.boot is now passed to Cortland AppleTalk.
*             If it is a stand alone ProDOS/8 (not P8/16 config) a
*             zero is stored in $E100BD.  Two branches had to be
*             extended to accomodate the code which does this (these
*             are marked).
*              (File: PROLDR)
*
*        63.  Two DS directives were altered (" ,0 " added) so that
*             they generated bytes with a fixed value.  Successive
*             builds should now compare byte for byte EXCEPT for the
*             date string (around 1550 decimal into PRODOS file).
*              (File: SEL)
*
*        64.  The logic of the newly added SmartPort handler in the
*             loader has been changed to fix a bug in V1.2A2 which
*             prevents installation of SmartPort devices in any slot
*             OTHER than 5.  The check for slot five was moved down
*             past the installation of drives 1 and/or 2.
*              (File: DEVSRCH)
*
* Version 1.2B2 - by Mike Askins   09/06/86
*        65.  A bug is fixed in the loader which caused disk devices
*            in slot 2 to conflict ungracefully with more than two
*            devices in slot 5.  Now, if any disk device is detected
*            in slot 2, NO MORE THAN 2 units are installed in slot 5.
*             (File: DEVSRCH)
*
*        66.  The Cortland Clock Driver now sets main memory before
*            doing the call to the miscellaneous tools to read the
*            clock hardware.  The main/aux state is then restored.
*
* Version 1.2B3 - by Kerry Laidlaw 09/07/86
*        67. Updated cclock routine to correct the anding of the
*            state register.
*             (File:CCLOCK)
*
* Version 1.2   - by Mike Askins   09/08/86
*        No changes
*
* Version 1.2   - by Mike Askins   09/23/86
*        68. Inserted a patch into RELOC to fix a bug in the 1.0 GS
*            ROM which caused the internal CX ROM space to be left
*            mapped in after a boot failure on SmartPort.  See the
*            documentation in RELOC to find out why the patch was
*            placed here (it has nothing to do with the RELOCation
*            process!).
*
* Version 1.2   - by Kerry Laidlaw 09/23/86
*        69. Fixed a bug in the dispatcher that trashes screen when
*            executed with the prefix set to nil.
*            Previously when an error occured when the pathname
*            was checked, the message at the top of the screen
*            was redisplayed. Now we are jumping so the message
*            is not redisplayed.  It saves us 2 bytes....
*             (File:SEL)
*
* Version 1.3   - by Mike Askins, Fern Bachman - 10/17/86
*        70. The code that resets the phase lines for Disk //s has been
*            changed so that the phase clearing is done with a load, not
*            a store.  Stores to even numbered locations on the disk
*            hardware cause data bus contention which is just not cool.
*            The routine has been changed to access all 8 even locations
*            which not only clears the phases but forces read mode (as
*            well as 1st drive and motor off) on entry to the disk code.
*            DOS used to do this and ProDOS did not.  If for some reason
*            (copy protection, runaway programs) l7 was left high on
*            entry to the disk routines, and the disk routines checked
*            write protect with l6 high:  BINGO -- we're in write mode.
*            Forcing read mode initially leaves less to chance.
*            to assemble ProDOS8 with cross reference tables.
*        71. The file MLI was changed to allow ASM816 version 1.4.2 to
*            allow for cross reference listings to be generated.
*            Assembling the file MLI generates ProDOS8 without listings.
*            Assembling the file L.MLI generates PorDOS8 with a listing.
*            NOTE: A blank RAM disk card called /RAM1 must be installed
*                  in the system to cross references to be generated.
*        72. The 'date' directive was removed in the file DEVSRCH
*            and an ASC 'xx-xxx-xx' directive replaced it.
*
* Version 1.3   - by Ray Chiang   11/07/86
*        73. In reference to rev notes 41 and 49, index blocks now
*            have their contents flipped when the file is deleted
*            and their contents are fully zeroed when EOF cutback
*            occurs.  This technique allows scavenging programs to
*            possibly recover files that were accidently deleted.
*            Also the possibility of unclaimed blocks 'looking'
*            like valid index blocks is reduced.  Previous to this
*            revision, whole index blocks from tree files were
*            being released back into the disk.
*            (files: DESTROY,DETREE,WRKSPACE)
*
* Version 1.3   - by Fern Bachman 11/17/86
*        74. The SmartPort interface card (our Liron interface card)
*            does not set up its device chain unless a ProDOS call
*            is made to it.  Therefore in DEVSRCH where Mike makes
*            SmartPort calls the card is not setup yet so it returns
*            00 devices in its chain.  This results in the card/drives
*            never being seen by ProDOS.  To fix that we will now make
*            a ProDOS status call before SmartPort status calls.  This
*            should guarantee valid device counts.
*            (file: DEVSRCH)
*
* Version 1.4   - by Ray Chiang/Fern Bachman 02/03/87
*        75. Fix illegal 65C02 instruction in 6502 code.  ie change
*            the BRA to a BEQ instruction.
*
* Version 1.4   - by Mike Askins/Fern Bachman 02/12/87
*        76. Changed RSETPHSE routine to only clear the phase lines.
*            And we clear Q7 so no writes can accidently occur.
*
* Version 1.4  - by Ray Chiang/Mike Askins 03/23/87
*        77. Simple programming error in fix 76 .
*
* Version 1.4 - Ray Chiang 04/17/87
*        78. No changes, released to SCM
*
* Version 1.5d1 - Grady Ward 2 Sep 87
*         79.  Fixed overrun problem in READ.WRITE
*              Also, changed p16 patch addresses
*
*         80.  Made call to DEVMGR surrounded by NOP's so that
*              it can be patched by p16 and pquit more easily
*              (for both cache and AppleTalk booting)
*
*
* Version 1.5d7 - Grady Ward 20 Nov 87 Summary of Changes
*         81.  Change to READ.WRITE in tstwprot to disable interrupts
*              if going to use DMGR (Caching)
*
*         82.  P8 code has been extensively moved about to make room
*              for patches to DMGR dispatch (approximately 14 bytes
*              were needed for AppleTalk booting patches caching patches)
*
* Version 1.5d8 4-Dec-87
*
*          83.  Change some asc strings, like "system" uppercase.
*
* Version 1.5d11 20-Jan-88
*
*           84.  Took out $42 generic AppleTalk Call
*
* Version 1.5b2 16-Feb-88
*
*            85.  Restored asl mliactv to lsr in "exitmli"
*
* Version 1.5b3 1-Mar-88
*
*            86. Clear ESC in keyboard if booting on Apple //c
*                ("slow" down for Zip Chip)
* Version 1.6 14-Jun-88
*
*            87. Set up parallel pfixptr to fix
*                AppleTalk PFI misinterpretation
*                of two's comp prefix pointer
*
* Version 1.7 22-July-88
*
*            88.  When setting eof backwards, make sure
*                 volumes bitmaps are counted before inc
*                 free blocks
*
*            89.  When installing ramdisk, make sure slot3rom
*                 is preserved rather than overwritten
*
*            90.  In system death, check "cortflag" rather than
*                 "cortland" to ascertain what system we're on
*
*             91.  Waited to restore slot3 firmware until just before
*                  gquit is called at jspare
*
*             92.  Now permit invisible bit to be set with set file info
*                  (bit 2 of d.attr byte)
*
************************************************************************
*
*
* EdNet v1.0x01 - by Kerry Laidlaw - 6/5/85
*+++++++     The following changes are made to support transparent
*            file access for the AppleTalk network.  This version
*            will be the user (student) stations ProDOS.  It has been
*            decided that this version of ProDOS will only support
*            128k systems.
*
*      EN1.  The RWTS routines are now running in LC, b2 above
*            the dispatcher code ($D400-$DAE9).  To do this the
*            loader was changed to load the RWTS routines into bank 2
*            starting at $d400, and a dummy RWTS entry at $D000 b1,
*            was entered which only does a CLD followed by a JMP $FF90.
*            The routine at $FF90 is at the end of the RAM code file
*            where a few extra bytes were dangling.
* NOTE: FOR ANY FUTURE MAINTAINER of this code.  As of 5/88, all
* ProDOS 8, 16, and BASIC.SYSTEM bugs are archived as ProDOS bug
* in the B.R.C. archive, priority 5.  Please look there before
* making any changes to p8 or p16.  Grady Ward
*
*      EN2.  Modified the block file manager to go to the AppleTalk
*            command when the pathname corresponds to /ATALK.
*            The new DOATALK file will house all the AppleTalk interface
*            command handling.
*            The MLI.BUILD BASIC program was updated to handle 7 more
*            pages of code in the MLI.2 file.
*             (Files:BFMGR,DATATBLS,DOATALK,WRKSPACE)
*
*      EN3.  Changed loader to relocate Atalk drivers to Aux LC.
*            Also changed ATP caller to go thru the "bridge" mechanism.
*            This bridge routine is so named because its purpose is to
*            get an entry address to ATP, FAP etc., as contained in
*            the address table labled ATALKTBL, and jsr to the
*            routine in the Aux LC.  This address table is
*            located at the beginning of the ATP driver file COMMANDS.
*            At load time, this table is copied into space reserved
*            for it in the file XDOSMLI.
*            Also, the ATP interrupt handler has been pre-installed
*            into ProDOS in the file XDOSMLI.
*            The RPM STUB that will be called when characters are
*            written to the AppleTalk card was placed in the file
*            MEMMGR.  The Loader now installs the hooks to the RPM
*            STUB in the AppleTalk card's screen holes.
*             (Files:PROLDR,MEMMGR,XDOSMLI,COMMANDS)
*
******************************************************

; ####################################################################################################
; #   END OF FILE:  REVISIONS
; #   LINES      :  639
; #   CHARACTERS :  31226
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
	org	$2000
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  EQUATES
; ####################################################################################################

                sbtl         'prodos machine language interface'
dispadr         equ          $1000                     ;dispatcher load address
rwts            equ          $d000                     ;disk driver entry
orig            equ          $d700
orig1           equ          $de00
globals         equ          $bf00
inthandler      equ          $ff9b                     ; start of interrupt handler.
network         equ          $d400                     ;applebus driver (main lc - bank 2)
pathbuf         equ          orig
fcb             equ          orig+$100                 ;file control block
vcb             equ          orig+$200                 ;volume control block
bmbuf           equ          orig+$300                 ;bit map buffer
gbuf            equ          orig+$500                 ;general buffer
*
*
*
*
*  load addresses in build.prodos basic program
*
mli.0           equ          $2000                     ;mli loader/relocater
ram.1           equ          mli.0+$b00                ;$2b00 - installer for /ram
ram.0           equ          ram.1+$100                ;$2b00 - /ram driver in aux mem
ram.2           equ          ram.0+$200                ;$2d00 - /ram driver in main lc.
mli.2           equ          ram.2+$100                ;$2e00 - mli
mli.1           equ          mli.2+$2100               ;$4f00 - global page
tclock.0        equ          mli.1+$100                ;$5000 - tclock driver
mli.3           equ          tclock.0+$9b              ;$509b - interrupts
xrw.0           equ          tclock.0+$100             ;$5100 - disk core routines
sel.0           equ          xrw.0+$700                ;$5800 - dispatcher
*
********* see rev note #50 *********
*
cclock.0        equ          sel.0+$300                ; $5b00 - cortland clock driver
************************************
* -------------------- see rev note 20 and 50 -----------------
*bus.0 equ sel.0+$300 ;$5b00 - applebus driver
* -------------------------------------------------------
*
tclk.in         equ          pathbuf+$42               ;clock driver execution address
*
* standard error codes
*
badscnum        equ          $01                       ;bad system call #
badscpcnt       equ          $04                       ;bad call parameter count
intblful        equ          $25                       ;interupt table full.
xioerr          equ          $27
xnodrv          equ          $28                       ;no device connected.
xnowrite        equ          $2b                       ;disk/media is hardware write protected
dswtched        equ          $2e                       ;wrong volume is mounted on active device.
devoffline      equ          $2f                       ; device off line, or no disk in drive.
badpath         equ          $40                       ;invalid pathname syntax
fcbfull         equ          $42                       ;file control block full
badrefnum       equ          $43                       ;invalid refnum
vnferr          equ          $45                       ;volume not found
pathnotfnd      equ          $44                       ;pathname not found
fnferr          equ          $46                       ;file not found
duperr          equ          $47                       ;duplicate file name error
ovrerr          equ          $48                       ;not enough disk space for preallocation
dirfull         equ          $49                       ;directory full error
cpterr          equ          $4a                       ;file incompatible sos version
typerr          equ          $4b                       ;not currently supported storage type
eoferr          equ          $4c                       ;position attempted beyond end of file
posnerr         equ          $4d                       ;illegal position (l.t. 0 or g.t. $ffffff)
accserr         equ          $4e                       ;file access r/w request conflicts with attributes.
filbusy         equ          $50                       ;either write was requested or write access already allocated.
direrr          equ          $51                       ; directory entry count inconsistent with actual entries
notsos          equ          $52                       ;not an xdos diskette
badlstcnt       equ          $53                       ;invalid value in list parameter
vcbfull         equ          $55                       ;too many devices...
badbuf          equ          $56
dupvol          equ          $57                       ;duplicate volume can't be logged in.
bitmapadr       equ          $5a                       ; bit map disk address impossible
*
* fatal errors
*
badirq          equ          $01                       ;unclaimed interrupt
vcberr          equ          $0a                       ;volume control block not usable
fcberr          equ          $0b
alcerr          equ          $0c                       ;allocation blocks invalid
                page
*
* constants
*
seedtyp         equ          1
saptyp          equ          2
tretyp          equ          3
dirtyp          equ          $d
hedtyp          equ          $e
rdcmd           equ          $1
wrtcmd          equ          $2
statcmd         equ          $00                       ;request status, no error=ready
pretime         equ          $20                       ;command needs current date/time stamp
preref          equ          $40                       ;command requires fcb address and verification
prepath         equ          $80                       ;command has pathname to preprocess
*
* volume status constants (bits)
*
*
* file status constants
*
datalc          equ          $1                        ;data block not allocated.
idxalc          equ          $2                        ;index not allocated
topalc          equ          $4                        ;top index not allocated
stpmod          equ          $8                        ;storage type modified
usemod          equ          $10                       ;file usage modified
eofmod          equ          $20                       ;end of file modified
datmod          equ          $40                       ;data block modified
idxmod          equ          $80                       ;index block modified
fcbmod          equ          $80                       ; has fcb/directory been modified? (flush)
*
* file attributes constants
*
readen          equ          $1                        ;read enabled
writen          equ          $2                        ;write enabled
renamen         equ          $40                       ;rename ok when on.
dstroyen        equ          $80                       ;destroy ok when on.
                page
* header index constants
*
hnlen           equ          $0                        ;header name length (offset into header)
*hname equ $1 ; header name
hpenab          equ          $10                       ;password enable byte
hpass           equ          $11                       ;encoded password
hcrdt           equ          $18                       ;header creation date
* hcrtm equ $1a ;header creation time
hver            equ          $1c                       ;sos version that created directory
hcmp            equ          $1d                       ;backward compatible with sos version
hattr           equ          $1e                       ;header attributes- protect etc.
* hentln equ $1f ;length of each entry
* hment equ $20 ;maximum number of entries/block
hcent           equ          $21                       ;current number of files in directory
hrblk           equ          $23                       ;owner's directory address
hrent           equ          $25                       ;owner's directory entry number
hreln           equ          $26                       ;owner's directory entry length
vbmap           equ          hrblk
vtblk           equ          hrent                     ;(used for root directory only)
*
* volume control block index constants
*
vcbsize         equ          $20                       ;current vcb is 32 bytes per entry (ver 0)
vcbnml          equ          0                         ;volume name length byte
vcbnam          equ          1                         ;volume name
vcbdev          equ          $10                       ;volume's device
vcbstat         equ          $11                       ;volume status. (80=files open. 40=disk switched.)
vcbtblk         equ          $12                       ;total blocks on this volume
vcbtfre         equ          $14                       ;number of unused blocks
vcbroot         equ          $16                       ;root directory (disk) address
*vcbmorg equ $18 ; map organization (not supported by v 0)
*vcbmbuf equ $19 ; bit map buf num
vcbdmap         equ          $1a                       ;first (disk) address of bitmap(s)
vcbcmap         equ          $1c                       ;relative address of bit map with space (add to vcbdmap)
*vcbmnum equ $1d ; relative bit map currently in memory
vcbopnc         equ          $1e                       ;current number of open files.
*vcb addr $1f reserved
*
* file control block index constants
*
fcbrefn         equ          0                         ;file reference number (position sensitive)
fcbdevn         equ          1                         ;device (number) on which file resides
*fcbhead equ 2 ; block address of file's directory header
*fcbdirb equ 4 ; block address of file's directory
fcbentn         equ          6                         ;entry number within directory block
fcbstyp         equ          7                         ;storage type - seed, sapling, tree, etc.
fcbstat         equ          8                         ;status - index/data/eof/usage/type modified.
fcbattr         equ          9                         ;attributes - read/write enable, newline enable.
fcbnewl         equ          $a                        ;new line terminator (all 8 bits significant).
fcbfbuf         equ          $b                        ;buffer number
fcbfrst         equ          $c                        ;first block of file
fcbidxb         equ          $e                        ;block address of index (0 if no index)
fcbdatb         equ          $10                       ;block address of data
fcbmark         equ          $12                       ;current file marker.
fcbeof          equ          $15                       ;logical end of file.
fcbuse          equ          $18                       ;actual number of blocks allocated to this file.
*fcb addr $1a reserved
fcblevl         equ          $1b                       ; level at which this file was opened
fcbdirty        equ          $1c                       ; fcb marked as modified
fcbnlmsk        equ          $1f
                page
*
* zero page stuff
*
par             equ          $40
device          equ          par+2
dhpcmd          equ          device
unitnum         equ          device+1
dbufpl          equ          device+2
dbufph          equ          dbufpl+1
bloknml         equ          device+4
bloknmh         equ          bloknml+1
*
intcmd          equ          dhpcmd
*
ztemps          equ          par+8
tpath           equ          ztemps
drbufpl         equ          ztemps
drbufph         equ          drbufpl+1
tindx           equ          ztemps
datptr          equ          ztemps+2
posptr          equ          ztemps+4
usrbuf          equ          ztemps+6
*
* xdos parameters:
*
c.pcnt          equ          $0                        ; (count)
c.devnum        equ          $1                        ; (value)
c.refnum        equ          $1                        ; (value)
c.intnum        equ          $1                        ; (value)
c.path          equ          $1                        ;&2 (pointer)
c.isnewl        equ          $2                        ; (mask)
c.datbuf        equ          $2                        ;&3 (value)
c.bufadr        equ          $2                        ;&3 (address)
c.intadr        equ          $2                        ;&3 (address)
c.mark          equ          $2                        ;->4 (value)
c.eof           equ          $2                        ;->4 (value)
c.attr          equ          $3                        ; (flags)
c.newl          equ          $3                        ; (character)
c.bufptr        equ          $3                        ;&4 (pointer)
c.nwpath        equ          $3                        ;&4 (pointer)
c.filid         equ          $4                        ; (value)
c.reqcnt        equ          $4                        ;&5 (value)
c.blknum        equ          $4                        ;&5 (address)
c.outref        equ          $5
c.auxid         equ          $5                        ;&6 (value)
c.trnscnt       equ          $6                        ;&7 (value)
c.fkind         equ          $7                        ; (value)
c.date          equ          $8                        ;&9 (value)
c.outblk        equ          $8                        ;&9 (count)
c.time          equ          $a                        ;&b (value)
c.moddate       equ          $a                        ;&b (value)
c.modtime       equ          $c                        ;&d (value)
c.credate       equ          $e                        ;&f (value)
c.cretime       equ          $10                       ;&11 (value)
*
altram          equ          $c083
irqvect         equ          $fffe                     ;location of irq vector
romirq          equ          $fa41                     ;monitor rom irq entry
m.break         equ          $fa59                     ;monitor break vector
m.reset         equ          $ff59                     ;monitor reset entry
m.and           equ          m.reset                   ;& vector
m.ctl.y         equ          m.reset                   ;control y vector
m.nmi           equ          m.reset                   ;nmi vector
*
rtbl            equ          $10
src             equ          $12
dst             equ          $14
cnt             equ          $16
cde             equ          $18
ecde            equ          $1a
look            equ          $0a                       ;must go at $000a!!
apple           equ          $0c
unit            equ          $43
home            equ          $fc58
gopro           equ          $bf00
lodintrp        equ          $800
pbuf            equ          $280
reset           equ          $3f2
name            equ          pbuf
prefix          equ          $c6
onlyne          equ          $c5                       ;mli online call #
iopen           equ          $c8
igeof           equ          $d1
iread           equ          $ca
iclos           equ          $cc
getfileinfo     equ          $c4                       ; prodos get file info call number.
idbrd           equ          $80
*
* soft switches
*
ramin           equ          $c08b
ramin2          equ          $c083
romin           equ          $c082                     ;swap rom in, write protect ram
romin1          equ          $c081                     ;swap rom in w/o w-prot ram
slot3rom        equ          $c00b                     ;write location to switch in slot 3 rom
read3rom        equ          $c017                     ; bit 7 =1 if slot space 3 enabled
int3rom         equ          $c00a                     ;write location to switch in internal 3 rom

; ####################################################################################################
; #   END OF FILE:  EQUATES
; #   LINES      :  298
; #   CHARACTERS :  16329
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  PROLDR
; ####################################################################################################

                sbtl         'prodos kernel loader'
*
********* see rev note #45/57 **********
*
*proldr equ *
* ldx #$ff ; initialize main stack pointer
* txs  ; to $ff.
*************************************
*
****************** see rev note #57 *********
*
                jmp          prostart                  ; normal boot entry point....
                inc          setuprts                  ; setup and rts entry point....
prostart        equ          *
*********************************************
                lda          unit                      ;get boot device number.
                sta          bunit                     ;save it for later 'prefix'
                jsr          greet                     ;put up greeting message.
                ldx          itpldr                    ;move interpreter loader to $800
                ldy          itpldr+1
                jsr          reloc
                bcs          m48k                      ;branch if error
*
proldr1         equ          *
                ldy          #0
                lda          #$ff                      ;make sure there is
                sta          $bfff                     ; at least 48k.
                eor          $bfff
                sec
*********** branch widened- see rev note #62 ***********
                bne          nogood0                   ;branch if not.
                sta          $bfff                     ;try again. once may have been luck!
                lda          $bfff
*********** branch widened- see rev note #62 ***********
                bne          nogood0                   ;hitch to hitch
                lda          romin
                jsr          whchrom                   ;get preliminary system configuration
                bcs          m48k                      ;branch if apple /// emulation
                lda          apple                     ;test for 48k configuration
                and          #$20                      ;by testing for 64k plus.
                bne          m64k                      ;branch if >48k
m48k            jmp          nogood                    ;must have at least 64k
m64k            ldx          ver64k                    ;now move/relocate whatever we got.
                ldy          ver64k+1
                jsr          reloc
                lda          kversion                  ;get current revision number
                sta          xdosver                   ;  and save it for directory use
*********** label added    see rev note #62 ***********
nogood0         equ          *                         ;hitch to nogood jump
                bcs          nogood1
                lda          romin
                ldx          $fbb3                     ;look for //e family
                cpx          #6
                bne          id1
                lda          #$e0                      ;phylum check on high 2 bits
                bit          $fbc0                     ;another approved location
                php                                    ;save the results from the bit
                lda          apple
                and          #$37                      ;mask off bits 7,6 and 3
                plp                                    ;get results back
                bvc          set3                      ;//c or //x
                bmi          set7                      ;branch if //e
set3            php                                    ;save the results from the bit again
                ora          #$8                       ;set bit 3 on
                plp
                bpl          mach2                     ;branch if //c
                ora          #$40
                bpl          savemach                  ;always...
mach2           inc          cflag-licode+lodintrp     ; make it easy to see if we're on //c later
                bvs          savemach
set7            ora          #$80
savemach        sta          apple
*
************ see rev note #50 **********
*
                lda          romin                     ; enable rom for cortland id routine.
                sec                                    ; carry will determine if cortland or not.
                jsr          $fe1f                     ; rts in all a //'s prior to cortland
                bcs          itsaiie                   ; branch if really a //e.
                inc          cortland                  ; set loader's cortland flag!
*
************ see rem note #62 **********
*
* if setuprts is zero, zero out os.boot for appletalk.
*  (setuprts reflects whether we're prodos 8 regular or running with
*  the p16 shell.
*
                lda          setuprts
                bne          itsp8
**** the os.boot value is hardwired to $e100bd ****
****  and the dfb defines a 65816 sta absolute long ****
                dfb          $8f,$bd,$00,$e1           ;zero is already in acc
itsp8           equ          *
*
****************************************
*
itsaiie         equ          *
****************************************
id1             equ          *
                lda          bunit                     ;place boot devnum in globals.
                sta          bbunit
                sta          lstdev
                jsr          devsrch                   ;finish setting up globals.
                lda          bbunit
                sta          lstdev
                jsr          lc1in
                ldx          tclkstuff                 ;and set up clock.
                ldy          tclkstuff+1
                jsr          reloc
nogood1         bcs          nogood2                   ;give up any time we got problems.
*
*  dispatcher 1 must go in bank 2 of language card
*    in a 64k or larger system.
*
                lda          machid
                and          #$20
                cmp          #$20
                bne          chkram                    ;not 64k or greater
                lda          #>calldisp
                sta          jspare+1                  ;put dispatcher relocater address
                lda          #<calldisp                ;  into jspare vector.
                sta          jspare+2
                lda          ramin2
                lda          ramin2                    ;switch in bank 2
                ldx          dspstuff                  ; relocate dispatcher and rwts
                ldy          dspstuff+1                ; drivers to main lc, b2.
                jsr          reloc
******************** see rev note #38 **********************
* -------------------- see rev note 20 -------------------------
* ldx busstuff ;set up bus driver
* ldy busstuff+1
* jsr reloc
* --------------------------------------------------------------
************************************************************
                lda          #$ee                      ;nonsense byte to distinguish bank 2
                sta          $d000
                jsr          lc1in                     ;switch bank 1 back in
                bcc          chkram
nogood2         jmp          nogood
*
* test for 128k so ram disk can be installed
*
chkram          lda          machid
                and          #$30
                eor          #$30
                bne          noramdsk                  ;branch if less than 128k system
*
*
************ see rev note #45 *************
*
                ldx          #$ff                      ; x used to init aux sp to $ff.
                php                                    ; save interrupt status
                pla                                    ; in a reg.
                sei                                    ; no interrupts for safety sake.
                sta          $c009                     ; swap in aux lc & zp & stack.
                stx          $101                      ; init aux sp to $ff.
                sta          $c008                     ; back to main lc, zp, and stack.
                pha                                    ; restore
                plp                                    ; interrupt status.
*******************************************
                sta          int3rom                   ;make sure internal slot 3 rom is in
                jsr          ram.1                     ;go install ramdisk
*
*
*  now check for interrupt vector.  if vector <$d000 then we
*    have new roms and should re-point vector in language card to
*    rom vector and set a flag byte.  in vector is >$d000, reset
*    flag byte and do nothing.
*
noramdsk        equ          *
                lda          romin1                    ;switch in rom
                ldy          irqvect
                ldx          irqvect+1                 ;get hi byte of irq vector
*
*--------------------- see rev note #29 ------------------------
*
* the jsr lc1in was moved here from after the bcs chk4card so the
* sta irqflag is written to the proper bank.
*
                jsr          lc1in                     ;put the lc,b1 for r/w back now!
*
                cpx          #$d0                      ;is it >$d000 (old roms)
                lda          #0                        ;anticipate not
                bcs          chk4card                  ;  but branch if they are old roms
                sta          $c009                     ;swap aux lc, zpg and stack
                lda          #$ff                      ;set aux stack pointer at $ff
                sta          $101                      ;  while we're here.
                stx          irqvect+1
                sty          irqvect                   ;save rom vector in aux lang. card
                sta          $c008                     ;swap in main lc, zpg and stack
                stx          irqvect+1
                sty          irqvect                   ;save rom vector in main lang. card
                lda          #1                        ;set irqflag to show new roms
chk4card        sta          irqflag
*
********** see rev note #61 ****************
********** see rev note #50 ****************
*
                lda          #0
                sta          cortflag                  ;assume we're not on a cortland
                lda          cortland                  ; are we running on a cortland?
                beq          nocort                    ; if not branch, and muck w/slot 3!
                inc          cortflag                  ;make it a one if we're on cortland
                jmp          docard
nocort          equ          *
*
********************************************
*
* ------------------- see rev note 19 ------------------------------
*  check for a rom in slot 3.  switch in internal $c300 firmware
*    if no rom seen.
*
                sta          int3rom                   ;start with internal firmware switched in
                lda          sltbyt                    ;get slots rom pattern
                and          #8                        ;mask off all but slot 3
                bne          isromin3                  ; branch if there is rom in slot three.
                jmp          noslot3rom                ; continue with boot....
isromin3        equ          *
*
* we've seen a rom in slot 3.  is it an external, identifiable
*   80-col card with interrupt routines?  if so, enable it.  if not,
*   switch in the internal $c300 firmware.
*
                sta          slot3rom                  ;switch in slot 3 rom
                lda          $c305                     ;1st generic terminal card id byte
                cmp          #$38
                bne          hitswtch                  ;branch if not a terminal card.
                lda          $c307                     ;2nd generic terminal card id byte
                cmp          #$18
                bne          hitswtch                  ;branch if not a terminal card.
                lda          $c30b                     ;3rd generic terminal card id byte
                cmp          #$01
                bne          hitswtch                  ;branch if not a terminal card.
                lda          $c30c                     ;is it an apple 80-col card compatible?
                and          #$f0                      ;mask off lo nibble
                cmp          #$80                      ; and check for $8n
                bne          hitswtch                  ;branch if not an 80-col card.
                lda          machid                    ;get the machine id
                and          #$c8
                cmp          #$c0                      ;is is a //+?
                beq          docard                    ;branch if it is.
                lda          $c3fa                     ;check for interrupt handler routine
                cmp          #$2c                      ; in the magic $c3fa spot.
                beq          docard                    ;branch if interrupt handler is there!
hitswtch        sta          int3rom                   ;internal $c300 rom
*
* verify that the card in the aux slot is actually there.
*
                sta          $c001                     ;80-store
                sta          $c055                     ;page2
                lda          #$ee
                sta          $400
                asl          a
                asl          $400
                cmp          $400
                bne          maybe                     ;branch if not there
                lsr          a
                lsr          $400
                cmp          $400
maybe           sta          $c054                     ;main memory
                sta          $c000                     ;80-store off
                beq          docard                    ;branch if card is there
                lda          machid                    ;get machine id byte
                and          #$fd                      ;mask off 80-col bit
                bne          docard1                   ;always..
*
* ok, the card's good.  leave it enabled and update the machid.
*
docard          lda          machid                    ;get machine id byte
                ora          #2                        ;turn bit 2 on to show 80-col card
docard1         sta          machid
* --------------------------------------------------------------
*
******** see rev note #50 **********
*
noslot3rom      equ          *
                lda          cortland                  ; are we running on a cortland?
                beq          notcortland               ; branch if not.
                lda          #$4c                      ; enable clock routine by
                sta          $bf06                     ; putting a jmp in front of clock vector.
                ldx          cclkstuff                 ; now set up for relocating
                ldy          cclkstuff+1               ; the cortland clock driver.
                jsr          reloc                     ; and relocate it.
******* see rev note #58 ********
                lda          machid                    ; denote clock present in machid byte!
                ora          #1                        ; bit 0 set to 1.
                sta          machid                    ;
notcortland     equ          *
**********************************
*
********************* see rev note #57 **********
*
                lda          setuprts                  ; get value of setup entry point flag...
                beq          norts                     ; branch if normal boot...
                lda          romin                     ; make sure the rom is in for consistancy...
                rts                                    ; return to the caller at the setup entry point. ($2003)
setuprts        db           0                         ; 0->normal boot; <>0->return.
norts           equ          *
*************************************************
*
* now set prefix to boot device.
*
                jsr          gopro                     ; first 'online'(was labled bootpfx,#en3)
                dfb          onlyne
                dw           olparm
                bne          nogood                    ;branch if problems.
                lda          pbuf+1                    ;get volume name length.
                and          #$f                       ;strip devnum.
                beq          nogood                    ;branch if error.
                clc                                    ;add 1 for leading '/'
                adc          #1
                sta          pbuf                      ;save prefix length.
                lda          #$2f                      ;place leading '/' in pbuf.
                sta          pbuf+1
                jsr          gopro                     ;set prefix.
                dfb          prefix
                dw           prparm
                bne          nogood                    ;branch if problems.
                tax                                    ;acc = 0 after successful mli call
                stx          dst
                ldy          #2                        ;read directory into buffer starting
                lda          #$c                       ;  at $c00
rdbdir          sta          dst+1
                sta          dbbufr+1                  ;(using a pointer in zero page also)
                sty          dbblok
                stx          dbblok+1
                jsr          gopro
                dfb          idbrd                     ;block read
                dw           dbprms
                bne          nogood
                ldy          #3                        ;get next block number from link
                lda          (dst),y
                tax
                dey
                ora          (dst),y                   ;if both bytes are the same i.e. 0, 0
                beq          edbrd                     ; then no more blocks of directory
                lda          (dst),y
                tay
                lda          dst+1
                clc
                adc          #2                        ;add $200 to buffer pointer until buffer
                cmp          #$14                      ; points past $13ff.
                bcc          rdbdir                    ;if ok, read next block
edbrd           equ          *
                jmp          lodintrp                  ;all is well, load interpreter!!!
                skp          2
qscrn           equ          $5a9
                skp          2
nogood          sta          romin                     ;make sure rom is there.
                jsr          home                      ;clear video.
                ldy          #meslen                   ;print message centered on screen.
prmess          lda          errmess,y
                sta          qscrn,y
                dey
                bpl          prmess
hang            jmp          hang
*
meslen          equ          30
errmess         asc          "RELOCATION/  CONFIGURATION ERROR"
*
olparm          dfb          $02
bunit           dfb          $60
                dw           pbuf+1
                skp          1
prparm          dfb          $01
                dw           pbuf
                skp          1
dbprms          dfb          $03
bbunit          dfb          $00
dbbufr          dw           $00
dbblok          dw           $00
*
*
                page
czero           equ          $00
cmove           equ          $01
cradd           equ          $03
crloc           equ          $04
cdone           equ          $ff
at.load.addr    equ          $4000                     ; atalk file will load here. (*#en3*)
                skp          1
itpldr          dw           tablitp                   ;table for relocation of interp loader.
ver64k          dw           tabl64
tclkstuff       dw           rlclk64
dspstuff        dw           dsp64
*
********* see rev note #50 ********
*
cclkstuff       dw           cortclock                 ; address of cortland clock move table.
cortland        dfb          0                         ; cortland existance flag initially zero!
***********************************
*
*  code move tables are explained in file reloc.
*
tablitp         dfb          cmove                     ; move interpreter loader code & tables.
                dw           lodintrp                  ;code is address independent.
                dw           pclen
                dw           licode
*
pg3tbl          dfb          cmove
* ------------------- see rev note 15 --------------------------
auxgo           equ          $3d6                      ;entry point to aux lc driver call routine
*
                dw           auxgo                     ;was $3f0
                dw           $002a                     ; and $0010
* --------------------------------------------------------------
                dw           pg3stuf
                skp          1
                dfb          cmove
                dw           look
                dw           2
                dw           dst
                skp          1
                dfb          cmove                     ;move 128k test to zero page
                dw           tst128
                dw           end128
                dw           strt128
                skp          1
                dfb          cdone
                page
dsp64           dfb          cmove
                dw           $d100                     ;(lang card bank 2)
                dw           $0300                     ;3 pages
                dw           sel.0
*
****** see rev note #50 *******
*
* ifeq os-prodos
*bus db cmove ; move the atp drivers to mlc, b2.
* dw $d400 ; starting at $d400.
* dw $0c00 ; 3k of it.
* dw bus.0 ; load time address.
* fin
*
* -------------------- see rev note #en1 -----------------------
* --------------------------------------------------------------
                dfb          cdone
*
************** see rev note #en3 ******************
*
***************************************************
                page
****************************************************
* the following table is for moving the 64k version of
* the mli to its execution address.
****************************************************
*
********************* see rev note #38 *********************
*
tabl64          dfb          cmove                     ; relocate the interrupt/break/reset
                dw           inthandler                ; handler and associated vectors.
                dw           $0065                     ; number of bytes to relocate.
                dw           mli.3                     ; source address of code to relocate.
*************************************************************
                skp          2
                dfb          cmove                     ;move preset 64k version of globals
                dw           globals
                dw           $0100
                dw           mli.1
                skp          2
                dfb          czero                     ;clear buffers/workspace
                dw           orig
                dw           $700
                skp          2
                dfb          cmove                     ;move 64k version of mli to language card.
                dw           orig1                     ; see #45..put rwts in lc b2 to make mli.2
                dw           $2100                     ; mli length.
                dw           mli.2                     ;from address it was loaded at.
                skp          2
*
                dfb          cmove                     ;move 64k version of
                dw           rwts                      ; disk ii routines
                dw           $0700
                dw           xrw.0
                skp          1
                dfb          cdone                     ;clock moved later.
                skp          2
rlclk64         dfb          cmove                     ;lastly move/relocate thunderclock
                dw           tclk.in                   ; whether needed or not.
                dw           $007d
                dw           tclock.0
                skp          1
                dfb          crloc                     ;adjust slot addresses.
                dw           tclk.in
                dw           $0069
                dw           tclk.in
                dfb          0
clock64         equ          *+2
                dfb          $c1,$c1,$00               ;last changed by devsrch to correct slot#.
                skp          1
                dfb          cdone                     ;end of relocations.
*
********** see rev note #50 *********
*
cortclock       dfb          cmove                     ; cortland clock relocating table.
                dw           tclk.in                   ; destination address.
                dw           $7d                       ; length of 125 bytes.
                dw           cclock.0                  ; source load address of driver.
                dfb          cdone                     ;
***********************************
                page
errbuf          equ          $56
gointerp        equ          $2000
iscrn           equ          $7a8
idxl            equ          $10
entlen          equ          $c23
*
*
****************** see rev note #56 *************
*
* let's load and jsr to the appletalk configuaration file "atinit"
* if it is found.  if it is not found, just continue with the loading
* and running of the ".system" file.
*
licode          equ          *
                jsr          gopro                     ; make a get file info call to make
                db           getfileinfo               ; atinit file is there and is
                dw           gfi.list                  ; of the proper file type.
                bcc          gfi.ok                    ; branch if call successful...
                cmp          #$46                      ; was error file not found?
                beq          loadint                   ; branch if so and continue with interp load...
                jmp          atloaderr                 ; otherwise fatal i/o error in loading atinit file
gfi.ok          equ          *
                lda          gfi.type                  ; now see if atinit file is of proper type...
                cmp          #$e2                      ; is it the correct file type?
                bne          atloaderr                 ; error if wrong file type!
                jsr          gopro                     ;open atinit file.
                dfb          iopen
                dw           atopen                    ; parameter list...
                bne          atloaderr                 ; branch if error...
                jsr          gopro                     ;get file's length
                dfb          igeof
                dw           efparm
                bne          atloaderr                 ; branch on error...
                lda          eof+2                     ;make sure file will fit.
                bne          atloaderr                 ; branch if too big...
                lda          eof+1
                cmp          #$98                      ;max size is 38k
                bcs          atloaderr                 ; branch if too big...
                sta          rdlen+1
                lda          eof
                sta          rdlen                     ;read entire file.
                jsr          gopro
                dfb          iread
                dw           rdparm
                bne          atloaderr                 ; branch if too big...
                jsr          gopro
                dfb          iclos
                dw           clparm
                bne          atloaderr                 ; branch on error....
*
                lda          romin                     ; put rom on line for atinit....
                jsr          $2000                     ; call the atinit routine to set up appletalk stuff.
loadint         equ          *
                jmp          goloadint                 ; go execute the .system file!
*
atloaderr       equ          *                         ; fatal error if trouble loading atinit file..
                ldx          aterr                     ; load length of error msg.
aterrlp         lda          aterr,x
                sta          iscrn,x
                dex
                bne          aterrlp
aterrhang       beq          aterrhang                 ; hang. couldn't load atinit file....
aterr           str          'UNABLE TO LOAD ATINIT FILE'
gfi.list        equ          *-licode+lodintrp
                db           $a                        ; parameter count.
                dw           atinitname                ; pointer to file name.
                db           0                         ; access
gfi.type        equ          *-licode+lodintrp
                db           0                         ; file type.
                ds           13,0                      ; space for rest of parameters...
*
atopen          equ          *-licode+lodintrp
                db           3                         ; parameter count.
                dw           atinitname                ; pointer to "atinit" file name.
                dw           $1400                     ; address of i/o buffer.
                db           1                         ; reference number hard coded since no other files.
*
atinitname      equ          *-licode+lodintrp
                str          "atinit" ; name of appletalk config file.
*
goloadint       equ          *-licode+lodintrp
*********************************************
                lda          #$0c                      ;search directory already
                sta          idxl+1                    ; in memory between $c00 & $13ff.
                lda          #4                        ;start 1 entry past header.
                bne          addeln                    ;always...
*
nxentr          lda          idxl                      ;calc next entry posn.
addeln          clc
                adc          entlen                    ;bump to next entry address.
                sta          idxl
                bcs          pgecros                   ;branch if page cross.
                adc          entlen                    ;test for end of block.
                bcc          nocros                    ;branch if definitely not page cross.
                lda          idxl+1
                lsr          a                         ;end of block?
                bcc          nocros                    ;branch if not.
                cmp          #9                        ;end of directory?
                beq          noint1                    ;branch if no interpreter file.
                lda          #4                        ;reset index to first entry in next block.
                sta          idxl
pgecros         inc          idxl+1                    ;bump to next page.
nocros          ldy          #$10                      ;first off, check file type.
                lda          #$ff                      ;must be prodos sys file.
                eor          (idxl),y
                bne          nxentr                    ;branch if not.
                tay                                    ;else check to see if active.
                lda          (idxl),y
                beq          nxentr                    ;branch if deleted file.
                and          #$f                       ;strip file 'kind'.
                sta          name                      ;save name's length.
*
**************** see rev note #en3 ***************
*
**********************************************************
                cmp          #8                        ;must be at least 'x.system'
                bcc          nxentr                    ;otherwise, ignore it.
                bcs          skip2                     ;branch always...
noint1          beq          nointrp                   ;(branch extender)
*
skip2           tay                                    ;compare last 7 characters for '.system'.
                ldx          #$6
lkintrp         lda          (idxl),y
                eor          iterp,x
                asl          a
                bne          nxentr                    ;branch if something else.
                dey
                dex
                bpl          lkintrp
                skp          1
load.atalk      equ          *-licode+lodintrp         ; (*********** en3 ************)
                ldy          #0                        ;move name to pathname buffer.
mvintrp         iny
                lda          (idxl),y
                sta          name,y
                ora          #$80                      ;make it printable in case of error.
                sta          iomess+$11,y
                cpy          name                      ;all characters moved?
                bne          mvintrp
                lda          #$a0                      ;save a space after name.
                sta          iomess+$12,y
                tya                                    ;update error message length.
                adc          #$13                      ;(carry was set)
                sta          ierlen
                skp          1
                jsr          gopro                     ;open interpreter file.
                dfb          iopen
                dw           opparm
                bne          badlod
                jsr          gopro                     ;get file's length
                dfb          igeof
                dw           efparm
                bne          badlod
                lda          eof+2                     ;make sure file will fit.
                bne          toolong
                lda          eof+1
                cmp          #$98                      ;max size is 38k
                bcs          toolong
                sta          rdlen+1
                lda          eof
                sta          rdlen                     ;read entire file.
                jsr          gopro
                dfb          iread
                dw           rdparm
                beq          goclos                    ;branch if sucessful read.
                cmp          #errbuf                   ;memory conflict?
                beq          toolong
                bne          badlod                    ;report i/o error.
goclos          jsr          gopro
                dfb          iclos
                dw           clparm
                bne          badlod                    ;(branch never, we hope).
*
**************** see rev note #en3 ****************
*
***************************************************
* if we are booting on a //c and an escape is in the keyboard buffer
* then clear it so we dont interfere with start application
* (pizza accelerator chip requires ESC to shift speed down)
                lda          cflag-licode+lodintrp     ;booting on a 2c?
                beq          going                     ; branch if not
                lda          $c000                     ; fetch last key in board (pending or not)
                cmp          #$9b                      ; ESCAPE character? (with bit 7 on)
                bne          going                     ; branch if not
                sta          $c010                     ; clear keyboard strobe
going           equ          *
                lda          romin
                jmp          gointerp
cflag           dfb          $00                       ; a one if an apple 2 c
nointrp         equ          *
*
*********** see rev note #en3 ********
*
**************************************
                ldx          #$27                      ;report no interpreter.
nitrp           lda          nomess,x
                sta          iscrn,x
                dex
                bpl          nitrp
                bmi          hang10
*
badlod          ldy          ierlen                    ;center the bad news.
                lda          #$27
                sec
                sbc          ierlen
                lsr          a
                adc          ierlen
                tax
bdlod1          lda          iomess,y
                sta          iscrn,x
                dex
                dey
                bpl          bdlod1
                bmi          hang10
*
toolong         ldy          #$1e
tlong1          lda          lgmess,y
                sta          iscrn+5,y
                dex
                bpl          tlong1
hang10          bmi          hang10
*
nomess          equ          *-licode+lodintrp
                asc          '**  UNABLE TO FIND A ".SYSTEM" FILE  ** '
lgmess          equ          *-licode+lodintrp
                asc          '**  SYSTEM PROGRAM TOO LARGE  **'
iomess          equ          *-licode+lodintrp
                asc          '** UNABLE TO LOAD X.SYSTEM *********'
ierlen          equ          *-licode+lodintrp
                dfb          0
                skp          2
opparm          equ          *-licode+lodintrp
                dfb          $03
                dw           name
                dw           $1400
                dfb          $01
                skp          1
efparm          equ          *-licode+lodintrp
                dfb          $02
                dfb          01
eof             equ          efparm+2
                dfb          0,0,0
                skp          1
rdparm          equ          *-licode+lodintrp
                dfb          $04
                dfb          $01
                dw           $2000
rdlen           equ          rdparm+4
                dw           $0000
                dw           $0000
                skp          1
clparm          equ          *-licode+lodintrp
                dfb          01
                dfb          00
                skp          1
                skp          1
iterp           equ          *-licode+lodintrp
                asc          '.SYSTEM'
*
* note: atflg must be here so it also will get relocated!
*
*
pclen           equ          *-licode
*
***************** see rev note #en3 *****************
*
*
*****************************************************
                skp          2
*
pg3stuf         equ          *                         ;this stuff goes on page 3
* ------------------- see rev note 15 --------------------------
*
* locate between vectors in page 3 starting at $3d6
*
*  note: since this is treated as a subroutine from the mli,
*        nothing may use the stack in main ram area!!
*
*  x = 5 from calling routine to move parameter bytes in the call
lp1             equ          *                         ;address after relocation = $3d6
                sta          $c008                     ;swap in main z.p. & stack
                lda          $42,x                     ;get the parameter bytes
                sta          $c009                     ;switch in aux stack & z.p.
                sta          $42,x                     ;save them in aux zero page
                dex
                bpl          lp1
*
* at this time, a jsr is no good since we have the wrong stack pointer
*  the first, and last thing a ram based driver must do is take care
*  of the stack pointers saved in $100 & $101 of alt stack.
*
* this operational address (after relocation) is $3e3.  it must be
*   patched to a jmp $d100 when the ram based driver is installed.
*
                lda          #$28                      ;no device connected error
                sec                                    ;show an error
*
comebak         equ          *                         ;ram drivers in aux lc must jmp back to here
                sta          $c008
                rts                                    ;swap main z.p. & stack, and return
                dw           ramdrvr                   ;vector addr for patching into global page
                ds           4,0                       ;spare bytes to align following vectors to $3f0
* --------------------------------------------------------------
                dw           m.break                   ;brk vector
                dw           m.reset                   ;reset vector
                dfb          $5a                       ;power-up byte
                jmp          m.and                     ;'&' vector
                jmp          m.ctl.y                   ;ctrl-y vector
                jmp          m.nmi                     ;nmi vector
                dw           irqent                    ;interrupt vector to global page
                skp          2
lc1in           equ          *                         ;swap lc bank1 in
                lda          ramin
                lda          ramin
                rts
                page
whchrom         lda          #0                        ;assume standard apple ii first.
                sta          apple
                ldx          $fbb3                     ;look at the approved location...
                cpx          #$38                      ;apple ii? (actually is it autostart rom?)
                beq          muchram                   ;branch if it is..
                lda          #$80                      ;else try for apple iie.
                cpx          #6
                beq          muchram
                lda          #$40                      ;if that fails, try ii+.
                cpx          #$ea                      ;must be one of these values...
                bne          whatsit
                ldx          $fb1e                     ;if it passes as ii+, then
                cpx          #$ad                      ; it might be /// in emulation.
                beq          muchram
                lda          #$d0                      ;mark it as 48k /// emulation!
                cpx          #$8a                      ; if it passes the test.
                bne          whatsit                   ;branch always, well, maybe.
nsm             sec                                    ;48k not allowed so apple ///
                rts                                    ;  emulation is not sufficient memory
whatsit         lda          #$02                      ;machine unknown if we land here.
                sta          (dst),y
                bne          finram                    ;branch always
                skp          1
muchram         sta          apple                     ;save rom id.
                jsr          lc1in                     ;test for the presents of 'language'
                lda          #$aa                      ; card ram.
                sta          $d000
                eor          $d000                     ;if it is there, result is zero.
                bne          nsm                       ;branch if it is not.
                lsr          $d000                     ;else check twice just to be sure.
                lda          #$55
                eor          $d000
                bne          nsm
                lda          #$20                      ;indicate at lc ram available.
is64k           ora          apple
finram          jmp          tst128                    ;go test for 128k.
                skp          1
tst128          equ          $80                       ;use zpage for this routine
strt128         sta          apple                     ;save accumulated value.
                bpl          not128                    ;branch if sure it's less than 128k.
                skp          1
                lda          #$ee                      ;first try storing in aux mem
                sta          $c005                     ;write to aux while on main zp
                sta          $c003                     ;set to read aux ram
                sta          $c00                      ;check for sparse mem mapping
                sta          $800
                lda          $c00                      ;see if sparse memory -same value
                cmp          #$ee                      ;1k away
                bne          noaux
                asl          $c00                      ;may be sparse mem so change value
                asl          a                         ;& see what happens
                cmp          $c00
                bne          noaux
                cmp          $800
                bne          auxmem
noaux           sec                                    ;sparse mapping so no aux mem
                bcs          back
auxmem          clc                                    ;there is aux mem
back            sta          $c004                     ;switch  back to write main ram
                sta          $c002                     ;switch back main ram read
                bcs          not128                    ;branch if not 128k
                lda          apple                     ;else update identity of machine.
                ora          #$30                      ;indicate 128k present.
                sta          apple
                skp          1
not128          lda          look+1                    ;futs with pointer for apple test.
                sec
                sbc          #$05                      ;should result in $fb if zpage is ok.
                sta          look+1
                bcs          *+4                       ;(to the clc)
                dec          look
                clc
                rts
end128          equ          *-strt128                 ;byte count for routine move to zpage.

; ####################################################################################################
; #   END OF FILE:  PROLDR
; #   LINES      :  1095
; #   CHARACTERS :  56440
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  DEVSRCH
; ####################################################################################################

greet           lda          $c030
                sta          $c00c                     ;disable 80 columns (rev-e)
                sta          $c000                     ;disable '80store'
                jsr          $fe84
                jsr          $fb2f
                jsr          $fe93
                jsr          $fe89
                cld
* sei ; don't turn interrupts off!! *** see rev note #44 ***
                jsr          home                      ;clear screen
                ldx          #slin2-slin1-1            ;move greeting to screen.
grt1            lda          slin1,x                   ;"apple ii"
                sta          $4a8+20-4,x               ;$4a8 starts the line.
                dex
                bpl          grt1
                ldx          #slin3-slin2-1
grt2            lda          slin2,x                   ;"prodos (version)   (date)"
                sta          $5a8+20-grtlz,x           ;$5a8 starts the line
                dex
                bpl          grt2
                ldx          #slin4-slin3-1
grt3            lda          slin3,x                   ;(blank line)
                sta          $6a8+20-grtlzz,x          ;$6a8 starts the line
                dex
                bpl          grt3
                ldx          #slin5-slin4-1
grt4            lda          slin4,x
                sta          $750,x                    ;$750 starts the line
                dex
                bpl          grt4
                ldx          #grt6-slin5-1
grt5            lda          slin5,x
                sta          $7d0+20-grtlzzz,x         ;$7d0 starts the line
                dex
                bpl          grt5
                lda          $c030
                rts
*
slin1           asc          'APPLE II' ; 8 Chars Exactly'
slin2           asc          'PRODOS 8 V1.7        '
* change 72 <-------------------------------
                asc          '08-AUG-88' ;date (no leading spaces unless date <10)'
slin3           asc          '            '
slin4           asc          'COPYRIGHT APPLE COMPUTER, INC., 1983-88' ;39 chars '
slin5           asc          'ALL RIGHTS RESERVED.'
grt6            equ          *
grtlz           equ          (slin3-slin2)/2
grtlzz          equ          (slin4-slin3)/2
grtlzzz         equ          (grt6-slin5)/2
*
indrcn          equ          $10
devid           equ          $12
relc800         equ          $cfff
drv1adr         equ          $bf10
drv2adr         equ          $bf20
lstdev          equ          $bf30
* devcnt equ $bf31
* devlst equ $bf32
glbclk          equ          $bf06
* sltbyt equ $bf99
jump            equ          $4c
                page
***************************************************
*
* this routine finds all disk devices plugged into the
*  system's slots that follow apple's disk id convention.
*  the routine sets up the address and device table in
*  prodos's system global page.  13-sector disk ii's are
*  not configured since they may not function properly in
*  the 16 sector mode...
*
* profiles, and other intelligent devices, are expected to
*  have roms containing the disk i/o drivers.
*
* this routine was revved 8/21/86 to make sure that correct number
*  of smartport devices are installed, and that disk //s are always
*  searched last by placing them at the end of the list.  disk // unit
*  numbers are stacked at the end of the device table, while regular
*  devices are stacked at the beginning.  after all slots have been
*  searched the two lists are combined. see note 60.
*
numdevices      ds           8,0                       ;eight bytes for smartport call
*
driveradr       dw           0
d2idx           dfb          0
diskins2        dfb          0                         ;msb set if drive in slot 2
*
***************************************************
                skp          1
devsrch         ldx          #0
                stx          dst
                stx          dst+1
                stx          indrcn                    ;set up for search.
                dex
                stx          devcnt                    ;device count=none
                lda          #14                       ;start disk // area at the end of devlist
                sta          d2idx
*********************** see note #65 ***********************
*
* make a quick check of slot 2.  if there is a disk card there
*  clear the msb of diskins2.  this will limit the number of
*  devices in any slot 5 smartport card to 2.
*
                lda          #$c2
                sta          indrcn+1                  ;check slot 2
                jsr          cmpid                     ;is there a disk card in slot 2??
                ror          diskins2                  ;clear msb if so, set otherwise
*
**********************************************************
*
                lda          #$c7                      ;search slots from high to low.
                sta          indrcn+1
                skp          1
findsks1        equ          *
*
***************** code here became a subroutine ****************
************************* see note #65 *************************
*
                jsr          cmpid
                bcs          nxtdsk                    ;carry set means no card this slot
*
****************************************************************
*
                lda          (indrcn),y                ;check last byte of $cn rom
                beq          diskii                    ;if =00 then 16 sector disk ii.
                cmp          #$ff                      ;if =ff then 13 sector disk ii.
                bcs          nxtdsk                    ;ignore if 13 sector boot rom.
                sta          driveradr                 ;else, assume it's an intelligent disk for now.
*
                ldy          #7                        ;check for a smartport device
                lda          (indrcn),y
                bne          nosport
                jmp          smartport
*
nosport         equ          *
                ldy          #$fe                      ;get attributes byte.
                lda          (indrcn),y
                and          #$03                      ; & verify it provides read, write, and status calls
                cmp          #$03
                sec                                    ;assume it is a bozo brand disk...
                bne          nxtdsk
                skp          1
                jsr          setdevid
                clc
                php                                    ;remember that it's not a disk //
                lsr          a                         ;move # of units (0=1, 1=2) to carry.
                lda          indrcn+1                  ;low entry addr already on stack, save hi addr.
                bne          adevice                   ;branch always taken.
                skp          1
diskii          sta          devid                     ;disk ii's have nul attributes
                sec
                php                                    ;remember it's a disk //
                lda          d2blkio
                sta          driveradr
                lda          d2blkio+1
*
* the carry is already set telling installdev to install two devices
*  for disk //s.
*
adevice         equ          *
                sta          driveradr+1
*
                jsr          installdev                ;install one or two devices this slot
*
                plp                                    ;get back if it's disk //
                bcc          nodisk2
*
                dex                                    ;move the list pointer back
                dex          ;;;devcnt                    ;(installdev left x set)
                stx          devcnt
                dec          d2idx                     ;increase the disk two index
                dec          d2idx
                ldy          d2idx
*
                inx                                    ;increase x in case =$ff
                lda          devlst+1,x                ;
                sta          devlst,y
                lda          devlst,x
                sta          devlst+1,y
                dex                                    ;back to devcnt again
*
nodisk2         equ          *
*
*------------------------------------------------------------------
*
******************* see rev note #53 & #54 **********************
*
*ldy #$7 ; check smartport id rom byte at $cn07...
*lda (indrcn),y ; is it a $0?
*bne notsmartport ; branch if not.
*lda indrcn+1 ; now we are only special casing slot 5!
*cmp #$c5 ; is the smartport card in $c500 space?
*bne notsmartport ; branch if not.
*inx ; get to next unit number in devlst.
*lda #$2b ; deposit unit number $2b(slot 2, drive 1)
*sta devlst,x ; in devlst. (smartport unit 3)
*inx ; bump to next spot in devlst.
*lda #$ab ; deposit unit number $ab(slot 2, drive 2)
*sta devlst,x ; in devlst. (smartport unit 4)
*stx devcnt ; update device count.
*lda #$c5 ; now update hi byte
*sta drv1adr+5 ; of driver entry addresses...
*sta drv2adr+5 ;
*lda drv1adr+10 ; get low driver entry address...
*sta drv1adr+4 ; and update low bytes of
*sta drv2adr+4 ; driver entry addresses...
*notsmartport equ *
***********************************************
* -------------------- see rev note 33 ------------------------
* -------------------- see rev note 24 ----------------------
*lda indrcn+1 ;get slot #
*cmp #$c5 ;only slots 5 & 6 allow drives 3 & 4
*bcc nmdrvs ;  to be mapped into slot (#-4)
*cmp #$c7
*bcs nmdrvs
*lda devid
*and #$2 ;check for 3 or 4 drives
*beq nmdrvs ;branch if not
*lda devid
*lsr a ;move 4 drive bit into carry
*php ;  and save it.
*lda indrcn+1 ;get index to global device table for
*pha
*and #3 ;  this slot and map into lower slot.
*asl a
*tay
*pla
*and #7 ;use index again to..
*asl a
*asl a
*asl a ;  form device number.
*asl a
*and #$3f
*jsr stadrv
*plp ;get bit showing if 4 drives back
*ror a ;if 4 drives, then bit 7=1.
*bpl nodrv4 ;branch if a 3-drive device
*inx ;else assume that 4th drive is present.
*sta devlst,x ;  and add it to the device list.
*nodrv4 stx devcnt ;save updated device count.
*asl a ;shift # of drives back into carry.
*lda drv1adr+8,y ;get low address from parent slot
*pha
*lda indrcn+1 ;get high address of device driver.
*sta drv1adr+1,y ;save it in down-mapped slot
*bcc ndrv4a ;branch if 3 drives
*sta drv2adr+1,y ;save high address of drive 4
*pla
*pha
*sta drv2adr,y ;save low address for drive 4.
*ndrv4a pla ;now save low address for drive 3
*sta drv1adr,y
*nmdrvs equ *
* -----------------------------------------------------------
*
nxtdsk2         equ          *
                clc
                skp          1
nxtdsk          jsr          sltrom                    ;test for clock & other devices
                skp          1
                dec          indrcn+1                  ;set up for next lower slot.
                lda          indrcn+1                  ;have all slots been checked?
                and          #7
                beq          *+5                       ;(to the tay)
                jmp          findsks1                  ;branch if not.
*
* now copy the disk // list to the end of the regular list
*  start by making the device count include disk //s
*
                ldx          devcnt                    ;load up current devcnt-1
                lda          #14
                sec
                sbc          d2idx
                beq          d2snone                   ;if there were no disk //s, forget it
*
                clc
                adc          devcnt                    ;sum of disk //s and others
                sta          devcnt
*
                inx                                    ;move to open space in regular list
                ldy          #13                       ;first disk // entry
*
mlab            equ          *
                lda          devlst,y
                pha
                lda          devlst,x
                sta          devlst,y
                pla
                sta          devlst,x
*
                inx
                dey
                sty          d2idx                     ;use as a temp
                cpx          d2idx
                bcc          mlab                      ;continue 'til indices cross...
*
d2snone         equ          *
                ldy          #0
                ldx          devcnt                    ;now change the device order
srtdsk1         lda          devlst,x                  ; so that the boot device
                pha
                and          #$7f
                eor          lstdev                    ; will have highest priority
                asl          a
                bne          srtdsk2
                pla
                iny
srtdsk2         dex
                bpl          srtdsk1
                ldx          devcnt                    ;now reverse order of search, hi to lo.
                tya                                    ;was boot device found?
                beq          srtdsk3
                lda          lstdev                    ;make boot device first in search order.
                sta          devlst,x
                dex
                bmi          dsrend                    ;branch if only one device.
                dey                                    ;is this a 2 drive device?
                bmi          srtdsk3                   ;branch if not.
                eor          #$80                      ;make boot device, drive 2 next.
                sta          devlst,x
                dex
                bmi          dsrend                    ;branch if only one device, 2 drives.
srtdsk3         pla
                sta          devlst,x
                dex
                bpl          srtdsk3
dsrend          jsr          fndtrd                    ;save accumuated machine id.
                beq          whosit
                sta          machid
                rts
                skp          1
whosit          jmp          whatsit
                skp          1
stadrv          equ          *
                ora          devid                     ;combine with attributes.
                ldx          devcnt
                inx                                    ;put device number into device list.
                sta          devlst,x
                asl          a                         ;now form drive 2 device number, if any.
                rts
                skp          1
*
sltrom          bcc          isrom                     ;branch if disk drive.
                ldy          #6                        ;test this slot for clock card.
clkchk          lda          (indrcn),y
                cmp          clkid,y
                bne          notclk                    ;branch if not clock.
                dey
                dey
                bpl          clkchk
                lda          indrcn+1                  ;transfer high slot addr minus $c1 (default)
                sbc          #$c1                      ; to relocate references to clock rom.
                sta          clock64
                lda          #jump                     ;also enable jump vector in globals.
                sta          glbclk
                lda          apple                     ;mark clock as present
                beq          dsrend
                ora          #1
                sta          apple
                bne          isrom                     ;branch always taken.
                skp          1
notclk          ldy          #5                        ;test for 80 col card.
                lda          (indrcn),y                ; byte at a time.
                cmp          #$38
                bne          notcons
                ldy          #7                        ;test values are same as pascal's
                lda          (indrcn),y
                cmp          #$18
                bne          notcons
                ldy          #$b
                lda          (indrcn),y
                cmp          #1
                bne          notcons
                iny
                lda          (indrcn),y
                and          #$f0                      ;mask off low nibble
                cmp          #$80                      ;generic for 80-col card
                bne          notcons
                lda          apple
                beq          dsrend
                ora          #2
                sta          apple                     ;mark config for 80 col. present.
                bne          isrom                     ;branch always taken.
                skp          1
notcons         ldy          #0                        ;test for any rom.
                ldx          #0
                lda          (indrcn),y
                cmp          #$ff                      ;test for apple iii non slot.
                beq          norom                     ;branch if invalid rom.
tstrom          cmp          (indrcn),y                ;look for floating bus.
                bne          norom
                inx                                    ;loop 256 times.
                bne          tstrom
isrom           lda          indrcn+1                  ;mark a bit in slot byte
                and          #$7                       ; to indicate rom present.
                tax
                lda          sltbit,x
                ora          sltbyt
                sta          sltbyt
norom           rts
                skp          1
d2blkio         dw           rwts
dskid           equ          *
clkid           dfb          $08,$20,$28,$00,$58,$03,$70,$3c
sltbit          dfb          $00,$02,$04,$08,$10,$20,$40,$80
                skp          1
fndtrd          clc
                ldy          sltbit
ftrad1          lda          (look),y
                and          #$df
                adc          sltbit
                sta          sltbit
                rol          sltbit
                iny
                cpy          sltbit+3
                bne          ftrad1
                tya
                asl          a
                asl          a
                asl          a
                asl          a
                tay
                eor          sltbit
                adc          #$b
                bne          ftrad2
                lda          apple
                rts
ftrad2          lda          #0
                rts
*
installdev      equ          *                         ;made a sub 8/21/86
                php                                    ;and how many drives (carry).
                lda          indrcn+1                  ;get index to global device table for
                and          #7                        ;this slot
                asl          a
                tay                                    ; ... into y reg.
                asl          a
                asl          a                         ;now form device number.
                asl          a
                jsr          stadrv
                plp
                ror          a                         ;if 2 drives, then bit 7=1.
                bpl          nodrv2                    ;branch if a 1-drive device (i.e. profile)
                inx                                    ;else presume that second drive is present.
                sta          devlst,x
nodrv2          stx          devcnt                    ;save updated device count.
                asl          a                         ;shift # of drives back into carry.
                lda          driveradr                 ;get high address of device driver.
                sta          drv1adr,y
                bcc          ndrv2a                    ;branch if single drive
                sta          drv2adr,y
ndrv2a          equ          *
                lda          driveradr+1
                sta          drv1adr+1,y
                bcc          ndrv2b
                sta          drv2adr+1,y
ndrv2b          equ          *
                rts
*
*
* this piece of code (not a subroutine) is branched to if the slot
*  search code finds a smartport device.  it does a smartport status
*  call (code = 0) to determine the number of devices connected to
*  the "card".  it then installs from 0..4 units in the table.
*
smartport       equ          *
                jsr          setdevid                  ;set up the devid byte from attributes
*
* only map more than two devices if card is in slot 5
*
                lda          indrcn+1
                sta          driveradr+1               ;didn't set this yet
*cmp #$c5
*bne donesp
*
* do the call to smartport to get the number of devices
*
                lda          driveradr
                skp          1
*********************************************
* patch 74
*********************************************
                skp          1
                sta          pscall+1                  ;modify operand
                skp          2
                clc
                adc          #3
                sta          spcall+1
                lda          driveradr+1               ;no page cross possible
                sta          spcall+2
                skp          1
*********************************************
* patch 74
*********************************************
                skp          1
                sta          pscall+2                  ;modify operand
                asl          a                         ;convert $cn to $n0
                asl          a                         ;
                asl          a                         ;
                asl          a                         ;
                sta          $43                       ;unit number
                lda          #$00                      ;clear a few bytes
                sta          $42                       ;force a prodos status call
                sta          $44                       ;dummy pointer
                sta          $46                       ;number of bytes to transfer
                sta          $47                       ;number of bytes to transfer
                lda          #$10                      ;dummy pointer should be <>0
                sta          $45                       ;dummy pointer
                skp          1
*********************************************
* patch 74
*********************************************
                skp          1
pscall          equ          *                         ;prodos status call
                jsr          $0                        ;filled in by above code
                skp          1
spcall          equ          *
                jsr          $0                        ;filled in by above code
                dfb          $0                        ;this is a status call
                dw           spcallparms
*
* don't add devices if there are none connected
*
                lda          numdevices
                beq          donesp
*
* do the first and second device if it exists
*
                cmp          #2                        ;c set if 2,3,4
                jsr          installdev
*
* do the third and fourth drives if they exist
*  they cannot exist for any card other than one in slot 5
*
                lda          indrcn+1
                cmp          #$c5
                bne          donesp
*
********************* see note #65 *********************
*
* if this is slot 5, and if there is a disk card in slot 2,
*  only install 2 devices this slot.  thank you.
*
                bit          diskins2                  ;is there a disk in slot two?
                bpl          donesp
*
********************************************************
*
                lda          numdevices
                cmp          #3                        ;c set if 3,4,...
                bcc          donesp
                cmp          #4                        ;c set if 4,5,6,...
                lda          #$c2                      ;make it think it's slot 2
                sta          indrcn+1
                jsr          installdev
                lda          #$c5
                sta          indrcn+1
*
donesp          equ          *
                jmp          nxtdsk2                   ;we know it's a disk device
*
*
setdevid        equ          *
                ldy          #$fe
                lda          (indrcn),y
                lsr          a
                lsr          a
                lsr          a
                lsr          a
                sta          devid
                rts
*
*
************** moved from inline ****************
**************   see note #65    ****************
*
* input:   indrcn -  point to $cn00 of mystery card
* output:  carry    clear if disk card here, set ow
*          y        $ff
*
cmpid           equ          *
                lda          relc800                   ;release $c800 space from previous slot.
                ldy          #$5
cmpid2          lda          (indrcn),y                ;compare id bytes.
                cmp          dskid,y                   ;$cn07=don't care.
                sec
                bne          cibye                     ;$cn05=03
                dey                                    ;$cn03=00
                dey                                    ;$cn01=20
                bpl          cmpid2                    ;loop until all 4 id bytes match.
                clc
cibye           equ          *
                rts
*
*************************************************
*
* smartport parameter area
*
spcallparms     equ          *
                dfb          3                         ;number of parameters
                dfb          0                         ;unit number (code for smartport stat)
                dw           numdevices
                dfb          0                         ;status code = 0 (code for general status)
*
*--------------------------------------------------------------------
*
*  the original code (previous to the 8/21/86 revision) see note 60
*
*
*
*greet lda $c030
*sta $c00c ;disable 80 columns (rev-e)
*sta $c000 ;disable '80store'
*jsr $fe84
*jsr $fb2f
*jsr $fe93
*jsr $fe89
*cld
** sei ; don't turn interrupts off!! *** see rev note #44 ***
*jsr home ;clear screen
*ldx #slin2-slin1-1 ;move greeting to screen.
*grt1 lda slin1,x ;"apple ii"
*sta $4a8+20-4,x ;$4a8 starts the line.
*dex
*bpl grt1
*ldx #slin3-slin2-1
*grt2 lda slin2,x ;"prodos (version)   (date)"
*sta $5a8+20-grtlz,x ;$5a8 starts the line
*dex
*bpl grt2
*ldx #slin4-slin3-1
*grt3 lda slin3,x ;(blank line)
*sta $6a8+20-grtlzz,x ;$6a8 starts the line
*dex
*bpl grt3
*ldx #grt5-slin4-1
*grt4 lda slin4,x
*sta $7d0,x ;$7d0 starts the line
*dex
*bpl grt4
*lda $c030
*rts
*
*slin1 asc 'apple ii' ;8 chars
*ifeq os-prodos
*slin2 asc 'prodos 8 v1.2a1      '
*fin
*ifeq os-ednet
*slin2 asc 'prodos ednet 1.0x01  '
*fin
*date
*slin3 asc '            '
*slin4 asc 'copyright apple computer, inc., 1983-86' ;39 chars
*grt5 equ *
*grtlz equ slin3-slin2/2
*grtlzz equ slin4-slin3/2
*
*indrcn equ $10
*devid equ $12
*relc800 equ $cfff
*drv1adr equ $bf10
*drv2adr equ $bf20
*lstdev equ $bf30
** devcnt equ $bf31
** devlst equ $bf32
*glbclk equ $bf06
** sltbyt equ $bf99
*jump equ $4c
*page
*rep 60
*
** this routine finds all disk devices plugged into the
**  system's slots that follow apple's disk id convention.
**  the routine sets up the address and device table in
**  prodos's system global page.  13-sector disk ii's are
**  not configured since they may not function properly in
**  the 16 sector mode...
**
** profiles, and other intelligent devices, are expected to
**  have roms containing the disk i/o drivers.
**
*rep 60
*skp 1
*devsrch ldx #0
*stx dst
*stx dst+1
*stx indrcn ;set up for search.
*dex
*stx devcnt ;device count=none
*lda #$c7 ;search slots from high to low.
*sta indrcn+1
*skp 1
*findsks1 lda relc800 ;release $c800 space from previous slot.
*ldy #$5
*cmpid lda (indrcn),y ;compare id bytes.
*cmp dskid,y ;$cn07=don't care.
*sec
*bne nxtdsk1 ;$cn05=03
*dey ;$cn03=00
*dey ;$cn01=20
*bpl cmpid ;loop until all 4 id bytes match.
*lda (indrcn),y ;check last byte of $cn rom
*beq diskii ;if =00 then 16 sector disk ii.
*cmp #$ff ;if =ff then 13 sector disk ii.
*bcs nxtdsk1 ;ignore if 13 sector boot rom.
*pha ;else, assume it's an intelligent disk for now.
*dey ;get attributes byte.
*lda (indrcn),y
*pha ; & verify it provides read, write, and status calls
*and #$03
*cmp #$03
*beq smart ;branch if it does.
*pla ;else assume it is bozo brand disk...
*pla
*sec
*nxtdsk1 jmp nxtdsk ;branch always taken.
*skp 1
*smart pla ;get attributes again.
*lsr a
*lsr a
*lsr a
*lsr a ;move upper 4 bits to lower 4 bits of the devnum.
*sta devid
*lsr a ;move # of units (0=1, 1=2) to carry.
*lda indrcn+1 ;low entry addr already on stack, save hi addr.
*bne adevice ;branch always taken.
*skp 1
*diskii sta devid ;disk ii's have nul attributes
*lda d2blkio ;save low and hi addr for
*pha ; disk ii block i/o routine.
*lda d2blkio+1
*sec ;indicate possibly 2 drives per slot.
*adevice pha ;save vector address for now.
*php ;and how many drives (carry).
*lda indrcn+1 ;get index to global device table for
*and #7 ;this slot
*asl a
*tay ; ... into y reg.
*asl a
*asl a ;now form device number.
*asl a
*jsr stadrv
*plp
*ror a ;if 2 drives, then bit 7=1.
*bpl nodrv2 ;branch if a 1-drive device (i.e. profile)
*inx ;else presume that second drive is present.
*sta devlst,x
*nodrv2 stx devcnt ;save updated device count.
*asl a ;shift # of drives back into carry.
*pla ;get high address of device driver.
*sta drv1adr+1,y
*bcc ndrv2a ;branch if single drive
*sta drv2adr+1,y
*pla
*pha
*sta drv2adr,y ;save low address for drive 2.
*ndrv2a pla ;now save low address for drive 1 driver.
*sta drv1adr,y
**
******************* see rev note #53 & #54 **********************
**
*ldy #$7 ; check smartport id rom byte at $cn07...
*lda (indrcn),y ; is it a $0?
*bne notsmartport ; branch if not.
*lda indrcn+1 ; now we are only special casing slot 5!
*cmp #$c5 ; is the smartport card in $c500 space?
*bne notsmartport ; branch if not.
*inx ; get to next unit number in devlst.
*lda #$2b ; deposit unit number $2b(slot 2, drive 1)
*sta devlst,x ; in devlst. (smartport unit 3)
*inx ; bump to next spot in devlst.
*lda #$ab ; deposit unit number $ab(slot 2, drive 2)
*sta devlst,x ; in devlst. (smartport unit 4)
*stx devcnt ; update device count.
*lda #$c5 ; now update hi byte
*sta drv1adr+5 ; of driver entry addresses...
*sta drv2adr+5 ;
*lda drv1adr+10 ; get low driver entry address...
*sta drv1adr+4 ; and update low bytes of
*sta drv2adr+4 ; driver entry addresses...
*notsmartport equ *
***********************************************
* -------------------- see rev note 33 ------------------------
* -------------------- see rev note 24 ----------------------
*lda indrcn+1 ;get slot #
*cmp #$c5 ;only slots 5 & 6 allow drives 3 & 4
*bcc nmdrvs ;  to be mapped into slot (#-4)
*cmp #$c7
*bcs nmdrvs
*lda devid
*and #$2 ;check for 3 or 4 drives
*beq nmdrvs ;branch if not
*lda devid
*lsr a ;move 4 drive bit into carry
*php ;  and save it.
*lda indrcn+1 ;get index to global device table for
*pha
*and #3 ;  this slot and map into lower slot.
*asl a
*tay
*pla
*and #7 ;use index again to..
*asl a
*asl a
*asl a ;  form device number.
*asl a
*and #$3f
*jsr stadrv
*plp ;get bit showing if 4 drives back
*ror a ;if 4 drives, then bit 7=1.
*bpl nodrv4 ;branch if a 3-drive device
*inx ;else assume that 4th drive is present.
*sta devlst,x ;  and add it to the device list.
*nodrv4 stx devcnt ;save updated device count.
*asl a ;shift # of drives back into carry.
*lda drv1adr+8,y ;get low address from parent slot
*pha
*lda indrcn+1 ;get high address of device driver.
*sta drv1adr+1,y ;save it in down-mapped slot
*bcc ndrv4a ;branch if 3 drives
*sta drv2adr+1,y ;save high address of drive 4
*pla
*pha
*sta drv2adr,y ;save low address for drive 4.
*ndrv4a pla ;now save low address for drive 3
*sta drv1adr,y
*nmdrvs equ *
* -----------------------------------------------------------
*clc
*skp 1
*nxtdsk jsr sltrom ;test for clock & other devices
*skp 1
*dec indrcn+1 ;set up for next lower slot.
*lda indrcn+1 ;have all slots been checked?
*and #7
*beq *+5 ;(to the tay)
*jmp findsks1 ;branch if not.
*skp 1
*tay ;make y=0
*ldx devcnt ;now change the device order
*srtdsk1 lda devlst,x ; so that the boot device
*pha
*and #$7f
*eor lstdev ; will have highest priority
*asl a
*bne srtdsk2
*pla
*iny
*srtdsk2 dex
*bpl srtdsk1
*ldx devcnt ;now reverse order of search, hi to lo.
*tya ;was boot device found?
*beq srtdsk3
*lda lstdev ;make boot device first in search order.
*sta devlst,x
*dex
*bmi dsrend ;branch if only one device.
*dey ;is this a 2 drive device?
*bmi srtdsk3 ;branch if not.
*eor #$80 ;make boot device, drive 2 next.
*sta devlst,x
*dex
*bmi dsrend ;branch if only one device, 2 drives.
*srtdsk3 pla
*sta devlst,x
*dex
*bpl srtdsk3
*dsrend jsr fndtrd ;save accumuated machine id.
*beq whosit
*sta machid
*rts
*skp 1
*whosit jmp whatsit
*skp 1
*stadrv equ *
*ora devid ;combine with attributes.
*ldx devcnt
*inx ;put device number into device list.
*sta devlst,x
*asl a ;now form drive 2 device number, if any.
*rts
*skp 1
*sltrom bcc isrom ;branch if disk drive.
*ldy #6 ;test this slot for clock card.
*clkchk lda (indrcn),y
*cmp clkid,y
*bne notclk ;branch if not clock.
*dey
*dey
*bpl clkchk
*lda indrcn+1 ;transfer high slot addr minus $c1 (default)
*sbc #$c1 ; to relocate references to clock rom.
*sta clock64
*lda #jump ;also enable jump vector in globals.
*sta glbclk
*lda apple ;mark clock as present
*beq dsrend
*ora #1
*sta apple
*bne isrom ;branch always taken.
*skp 1
*notclk ldy #5 ;test for 80 col card.
*lda (indrcn),y ; byte at a time.
*cmp #$38
*bne notcons
*ldy #7 ;test values are same as pascal's
*lda (indrcn),y
*cmp #$18
*bne notcons
*ldy #$b
*lda (indrcn),y
*cmp #1
*bne notcons
*iny
*lda (indrcn),y
*and #$f0 ;mask off low nibble
*cmp #$80 ;generic for 80-col card
*bne notcons
*lda apple
*beq dsrend
*ora #2
*sta apple ;mark config for 80 col. present.
*bne isrom ;branch always taken.
*skp 1
*notcons ldy #0 ;test for any rom.
*ldx #0
*lda (indrcn),y
*cmp #$ff ;test for apple iii non slot.
*beq norom ;branch if invalid rom.
*tstrom cmp (indrcn),y ;look for floating bus.
*bne norom
*inx ;loop 256 times.
*bne tstrom
*isrom lda indrcn+1 ;mark a bit in slot byte
*and #$7 ; to indicate rom present.
*tax
*lda sltbit,x
*ora sltbyt
*sta sltbyt
*norom rts
*skp 1
*d2blkio dw rwts
*dskid equ *
*clkid dfb $08,$20,$28,$00,$58,$03,$70,$3c
*sltbit dfb $00,$02,$04,$08,$10,$20,$40,$80
*skp 1
*fndtrd clc
*ldy sltbit
*ftrad1 lda (look),y
*and #$df
*adc sltbit
*sta sltbit
*rol sltbit
*iny
*cpy sltbit+3
*bne ftrad1
*tya
*asl a
*asl a
*asl a
*asl a
*tay
*eor sltbit
*adc #$b
*bne ftrad2
*lda apple
*rts
*ftrad2 lda #0
*rts
v

; ####################################################################################################
; #   END OF FILE:  DEVSRCH
; #   LINES      :  975
; #   CHARACTERS :  34131
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  RELOC
; ####################################################################################################

                page
*******************************************************
* program/data relocation routine is driven by a table
* describing program, vectors, and data segments.  the
* table has the general format:
*  (1)command:     0= zero destinaton range.
*                  1= move data to from src to dst.
*                  2= high address ref tbl, relocate & move.
*                  3= lo-hi addr ref tbl, relocate & move.
*                  4= program, relocate & move.
*                 >4= end of table.
*  (2)dest addr:   address of where segment is to be moved.
*  (2)byte count:  length of segment.
*  (2)source addr: start address segment to be operated on,
*                  n/a if type=0, code does not have to be
*                  assembled at this address.
*  (1)segments:    number of address ranges to be tested
*                  and altered, n/a if type=0 or 1.
*                  limit and offset lists should each
*                  contain segments+1 (s) bytes.
*  (s)limitlow:    list of low page addresses to be tested.
*  (s)limithigh:   list of high page addresses to be tested.
*  (s)offset:      list of amounts to be added if
*                  low & high limits have been met.
*
* on entry: x=table address low, y=table address high
* on exit:  carry clear if no error; else carry set,
*           x=addrlo, y=addrhi of error causing source.
*           a=0 if input table error, =$ff if illegal opcode.
*******************************************************
                skp          1
reloc           stx          rtbl                      ;save address of control table
                sty          rtbl+1
*
**************** see note #68 *****************
*
* patch for the gs rom... force the intcxrom bit off
*  to guarantee that the internal/external status of
*  the slots are set per the control panel.
*
* the patch is placed here not because it belongs here;
*  it is here because it must be executed before whchrom and
*  the code between $2000 and the end of greet must stay
*  where it is (to avoid altering the location of the splashscreen
*  bytes which are patched by prodos/16!).
*
statereg        equ          $c068
*
                lda          statereg
                and          #$fe
                sta          statereg                  ;we have forced off intcxrom
*
************************************************
*
                skp          1
rloop           ldy          #0                        ;get relocation command
                lda          (rtbl),y
                cmp          #5                        ;if 5 or greater then done...
                bcs          rlend                     ;branch if done.
                tax
                iny                                    ;move destination address to
                lda          (rtbl),y                  ; zero page for indirect access.
                sta          dst
                iny
                lda          (rtbl),y
                sta          dst+1
                iny
                lda          (rtbl),y                  ;also the length (byte count)
                sta          cnt                       ; of the destination area.
                iny
                lda          (rtbl),y
                sta          cnt+1
                bmi          rlerr                     ;branch if >=32k
                txa                                    ;request to zero out destination?
                beq          zero                      ;branch if it is.
                page
                iny
                lda          (rtbl),y                  ;now get the source address.
                sta          src
                sta          cde                       ;src is used for the move, cde is
                iny                                    ; used for relocation.
                clc                                    ;add length to get final address
                adc          cnt
                sta          ecde
                lda          (rtbl),y
                sta          src+1
                sta          cde+1
                adc          cnt+1
                sta          ecde+1
                dex                                    ;now that set-up is done, test for 'move'
                beq          movem                     ;branch if move only (no relocation).
                stx          wsize                     ;save element size (1,2,3).
                iny
                lda          (rtbl),y                  ;now get the number of ranges
                sta          sgcnt                     ; that are valid relocation target addresses.
                tax                                    ;separate serial range groups into tables.
rlimlo          iny
                lda          (rtbl),y                  ;transfer low limits to 'limlo' table.
                sta          limlo,x
                dex
                bpl          rlimlo
                ldx          sgcnt
rlimhi          iny
                lda          (rtbl),y                  ;transfer high limits to 'limhi' table.
                sta          limhi,x
                dex
                bpl          rlimhi
                ldx          sgcnt
rofset          iny
                lda          (rtbl),y                  ;transfer offsets to 'ofset' table.
                sta          ofset,x
                dex
                bpl          rofset
                skp          1
                jsr          adjtbl                    ;adjust 'rtbl' to point at next spec.
                ldx          wsize                     ;test for machine code relocation.
                cpx          #3
                beq          rlcode                    ;branch if program relocation
                jsr          reladr                    ;otherwise, relocate addresses in
rlend1          jsr          move                      ; one or two byte tables, then move to destination.
                jmp          rloop                     ;do next table entry...
                skp          1
rlend           clc
                rts
                skp          1
rlerr           jmp          tblerr
                skp          1
rlcode          jsr          rlprog                    ;go relocate machine code references.
                jmp          rlend1
                page
zero            jsr          adjtbl                    ;adjust 'rtbl' pointer to next entry.
                lda          #0                        ;fill destination range with zeros.
                ldy          cnt+1                     ;is it at least a page?
                beq          zpart                     ;branch if less than 256 bytes.
                tay
zero1           sta          (dst),y
                iny
                bne          zero1
                inc          dst+1                     ;bump to next page.
                dec          cnt+1
                bne          zero1                     ;branch if more pages to clear.
zpart           ldy          cnt                       ;any bytes left to zero?
                beq          zeroed                    ;branch if not.
                tay
zpart1          sta          (dst),y
                iny
                cpy          cnt
                bcc          zpart1
zeroed          jmp          rloop                     ;do next thing in table.
                skp          1
movem           jsr          adjtbl
                jmp          rlend1
                skp          2
adjtbl          tya                                    ;add previous table length to 'rtbl'
                sec                                    ; to get position of next entry in table.
                adc          rtbl
                sta          rtbl
                bcc          adjtbl1
                inc          rtbl+1
adjtbl1         rts
                skp          2
move            lda          src+1                     ;determine if move is up, down,
                cmp          dst+1                     ; or not at all.
                bcc          movup                     ;branch if definitely up...
                bne          movdn                     ;branch if definitely down...
                lda          src
                cmp          dst
                bcc          movup                     ;branch if definitely up...
                bne          movdn                     ;branch if definitely down...
                rts                                    ;otherwise, don't move nutin.
                page
movup           ldy          cnt+1                     ;calc highest page of move up.
                tya
                clc
                adc          src+1
                sta          src+1                     ; and adjust src & dst accordingly.
                tya
                clc
                adc          dst+1
                sta          dst+1
                ldy          cnt                       ;move partial page first.
                beq          mvup2                     ;branch if no partial pages.
mvup1           dey
                lda          (src),y
                sta          (dst),y
                tya                                    ;end of page transfer?
                bne          mvup1
mvup2           dec          dst+1
                dec          src+1
                dec          cnt+1                     ;done with all pages?
                bpl          mvup1                     ;branch if not.
                rts
                skp          1
movdn           ldy          #0
                lda          cnt+1                     ;partial page move only?
                beq          mvdn2                     ;branch if less than a page to be moved.
mvdn1           lda          (src),y
                sta          (dst),y
                iny
                bne          mvdn1
                inc          dst+1                     ;bump addresses
                inc          src+1
                dec          cnt+1                     ;more pages?
                bne          mvdn1                     ;branch if more pages.
mvdn2           lda          cnt                       ;move partial page.
                beq          mvdn4                     ;branch if no more to move.
mvdn3           lda          (src),y
                sta          (dst),y
                iny
                cpy          cnt
                bne          mvdn3
mvdn4           rts                                    ;all done...
                page
reladr          ldy          wsize                     ;determine 1 or 2 byte reference
                dey
                lda          (cde),y
                jsr          adjadr                    ;relocate reference.
                lda          wsize                     ;update and test 'cde' pointer
                jsr          adjcde
                bcc          reladr                    ;branch if more to do.
                rts
                skp          1
rlprog          ldy          #0                        ;fetch next opcode.
                lda          (cde),y
                jsr          oplen                     ;determine if it's a 3 byte instruction.
                beq          rperr                     ;branch if not an opcode.
                cmp          #3
                bne          rlprg1
                ldy          #2
                jsr          adjadr                    ;relocate address
                lda          #3
rlprg1          jsr          adjcde                    ;update and test 'cde' for done.
                bcc          rlprog                    ;loop if more to do.
                rts
*
* error handling...
*
rperr           pla                                    ;return bad code address
                pla                                    ;first un-do stack
                ldx          cde
                ldy          cde+1
                lda          #$ff                      ;indicate bad opcode.
                sec                                    ;indicate error
                rts
*
tblerr          equ          *                         ;return table address error
                ldx          rtbl
                ldy          rtbl+1
                lda          #0                        ;indicate input table error
                sec
                rts
*
*
adjadr          lda          (cde),y                   ;get page address
                ldx          sgcnt                     ; and test against limits.
adjad1          cmp          limlo,x                   ;is it >= low?
                bcc          adjad2                    ;branch if not.
                cmp          limhi,x                   ;is it =< highest page limit.
                bcc          adjad3                    ;branch if it is.
                beq          adjad3
adjad2          dex                                    ;try next limit set.
                bpl          adjad1
                rts                                    ;return without adjustment.
adjad3          clc                                    ;add offset to form relocated
                adc          ofset,x                   ; page address.
                sta          (cde),y                   ;and replace old address with result.
                rts
                skp          2
adjcde          clc                                    ;update 'cde' pointer
                adc          cde
                ldy          cde+1
                bcc          adcde1                    ;branch if not page cross.
                iny                                    ;update high order address too.
adcde1          cpy          ecde+1                    ;has all code/data been processed?
                bcc          adcde2                    ;branch if definitely not.
                cmp          ecde                      ;if carry results set, end of code.
adcde2          sta          cde
                sty          cde+1                     ;save updated values.
                rts                                    ;return result (carry set=done).
                page
oplen           pha                                    ;form index to table and which 2-bit group.
                and          #3                        ;low 2 bits specify group.
                tay
                pla
                lsr          a                         ;upper 6 bits specify byte in table.
                lsr          a
                tax
                lda          opcodln,x
nxgroup         dey                                    ;is opcode length in lowest 2 bits of acc?
                bmi          rtnlen                    ;branch if it is.
                lsr          a
                lsr          a                         ;shift to next group
                bne          nxgroup                   ;if len=0 then error...
rtnlen          and          #3                        ;strip other garbage
                rts                                    ;if z-flg true, then error!!!
*
*
* the following table contains the length of each
* machine instruction (in two-bit groups).
*
opcodln         dfb          $09,$28,$19,$3c
                dfb          $0a,$28,$0d,$3c
                dfb          $0b,$2a,$19,$3f
                dfb          $0a,$28,$0d,$3c
                dfb          $09,$28,$19,$3f
                dfb          $0a,$28,$0d,$3c
                dfb          $09,$28,$19,$3f
                dfb          $0a,$28,$0d,$3c
                dfb          $08,$2a,$11,$3f
                dfb          $0a,$2a,$1d,$0c
                dfb          $2a,$2a,$19,$3f
                dfb          $0a,$2a,$1d,$3f
                dfb          $0a,$2a,$19,$3f
                dfb          $0a,$28,$0d,$3c
                dfb          $0a,$2a,$19,$3f
                dfb          $0a,$28,$0d,$3c
                skp          2
wsize           dfb          0
sgcnt           dfb          0
limlo           dfb          0,0,0,0,0,0,0,0
limhi           dfb          0,0,0,0,0,0,0,0
ofset           dfb          0,0,0,0,0,0,0,0
zzzend          ds           $2b00-*,0
* ram disk routines follow at $2a00 (*en3 - at $2b00*)
* dfb 0 ;this byte is needed to avoid a bug in edasm(*??en3??*)

; ####################################################################################################
; #   END OF FILE:  RELOC
; #   LINES      :  325
; #   CHARACTERS :  16023
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  GLOBALS
; ####################################################################################################

                sbtl         'global pages - 64k'
                org          globals
*
entry           jmp          mlient1                   ;mli call entry point
*
************ see rev note #36 *************************
*
*jspare jmp sys.rts ;jump vector to cold start/selector program, etc.
jspare          jmp          jspare                    ; will be changed to point to dispatcher
*                               caller by the loader.
*******************************************************
datetime        dfb          $60                       ; changed to $4c (jmp) if clock present.
                dw           tclk.in                   ; clock routine entry address.
syserr          jmp          syserr1                   ;error reporting hook.
sysdeath        jmp          sysdeath1                 ;system failure hook.
serr            dfb          $00                       ;error code, 0=no error.
                skp          1
*
* device driver vectors.
*
devadr01        dw           gnodev                    ;slot zero reserved
                dw           gnodev                    ;slot 1, drive 1
                dw           gnodev                    ;slot 2, drive 1
                dw           gnodev                    ;slot 3, drive 1
                dw           gnodev                    ;slot 4, drive 1
                dw           gnodev                    ;slot 5, drive 1
                dw           gnodev                    ;slot 6, drive 1
                dw           gnodev                    ;slot 7, drive 1
                dw           gnodev                    ;slot zero reserved
                dw           gnodev                    ;slot 1, drive 2
                dw           gnodev                    ;slot 2, drive 2
                dw           gnodev                    ;slot 3, drive 2
                dw           gnodev                    ;slot 4, drive 2
                dw           gnodev                    ;slot 5, drive 2
                dw           gnodev                    ;slot 6, drive 2
                dw           gnodev                    ;slot 7, drive 2
                skp          1
*
* configured device list by device number
* access order is last in list first.
*
devnum          dfb          $00                       ;most recent accessed device.
devcnt          dfb          $ff                       ;number of on-line devices (minus 1).
devlst          dfb          $0,0,0,0                  ;up to 14 units may be active.
                dfb          0,0,0,0,0
                dfb          0,0,0,0,0
                skp          1
                db           "(C)APPLE'83" ; AppleTALK writes over this area! DO NOT MOVE!"
mlient1         php
                sei
                jmp          mlicont
aftirq          sta          ramin
                jmp          fix45                     ;restore $45 after interrupt in lang card
*
****** see rev note #en3 ******
*
* note: this code was moved down here so a branch could reach gorpm.
*
*******************************
*
                ds           $bf56-*,0                 ; got to align this stuff!
*
old45           dfb          0
afbank          dfb          0
                skp          1
*
* memory map of the lower 48k.  each bit represents one page
* (256 bytes) of memory.  protected areas are marked with a
* 1, unprotected with a 0.  prodos dis-allows reading or
* buffer allocation in protected areas.
*
memtabl         dfb          $c0,$00,$00,$00,$00,$00,$00,$00
                dfb          $00,$00,$00,$00,$00,$00,$00,$00
                dfb          $00,$00,$00,$00,$00,$00,$00,$01
                page
*
* the addresses contained in this table are buffer addresses
* for currently open files.  these are informational only,
* and should not be changed by the user except through the
* mli call setbuf.
*
gl.buff         dw           $0000                     ;file number 1
                dw           $0000                     ;file number 2
                dw           $0000                     ;file number 3
                dw           $0000                     ;file number 4
                dw           $0000                     ;file number 5
                dw           $0000                     ;file number 6
                dw           $0000                     ;file number 7
                dw           $0000                     ;file number 8
                skp          1
*
* interrupt vectors are stored here.  again, this area is
* informational only, and should be changed only by calls
* to the mli to allocate_interrupt.  values of the a, x, y,
* stack, and status registers at the time of the most recent
* interrupt are also stored here.  in addition, the address
* interrupted is also preserved.  these may be used for
* performance studies and debugging, but should not be changed
* by the user.
*
intrupt1        dw           $0000                     ;interupt routine 1
intrupt2        dw           $0000                     ;interupt routine 2
intrupt3        dw           $0000                     ;interupt routine 3
intrupt4        dw           $0000                     ;interupt routine 4
intareg         dfb          $00                       ;a-register
intxreg         dfb          $00                       ;x-register
intyreg         dfb          $00                       ;y-register
intsreg         dfb          $00                       ;stack register
intpreg         dfb          $00                       ;status register
intbankid       dfb          $01                       ;rom, ram1, or ram2 ($d000 in lc)
intaddr         dw           $0000                     ;program counter return addr.
                skp          1
*
* the user may change the following options prior
* to calls to the mli.
*
datelo          dw           $0000                     ;bits 15-9=yr, 8-5=mo, 4-0=day
timelo          dw           $0000                     ;bits 12-8=hr, 5-0=min; low-hi format.
level           dfb          $00                       ;file level: used in open, flush, close.
bubit           dfb          $00                       ;backup bit disable, setfileinfo only.
spare1          dfb          $00                       ; Used to save A reg
newpfxptr       dfb          $00                       ; used as AppleTalk alternate prefix ptr
                page
*
* the following are informational only.  machid identifies
* the system attributes:
* (bit 3 off) bits 7,6-  00=ii  01=ii+   10=iie   11=/// emulation
* (bit 3 on)  bits 7,6-  00=na  01=na    10=//c   11=na
*             bits 5,4-  00=na  01=48k   10=64k   11=128k
*             bit  3    modifier for machid bits 7,6.
*             bit  2    reserved for future definition.
*             bit  1=1-  80 column card
*             bit  0=1-  recognizable clock card
*
* sltbyt indicates which slots are determined to have roms.
* pfixptr indicates an active prefix if it is non-zero.
* mliactv indicates an mli call in progress if it is non-zero.
* cmdadr is the address of the last mli call's parameter list.
* savx and savy are the values of x and y when the mli
*  was last called.
*
machid          dfb          $00                       ;machine identification.
sltbyt          dfb          $00                       ;'1' bits indicate rom in slot(bit#)
pfixptr         dfb          $00                       ;if = 0, no prefix active..
mliactv         dfb          $00                       ;if <> 0, mli call in progress
cmdadr          dw           $0000                     ;return address of last call to mli.
savex           dfb          $00                       ;x-reg on entry to mli
savey           dfb          $00                       ;y-reg on entry to mli
                skp          1
*
* the following space is reserved for language card bank
* switching routines.  all routines and addresses are
* subject to change at any time without notice and will,
* in fact, vary with system configuration.
* the routines presented here are for 64k systems only.
*
                skp          1
exit            eor          $e000                     ;test for rom enable.
                beq          exit1                     ;branch if ram enabled.
                sta          romin                     ;else enable rom and return.
                bne          exit2                     ;branch always
                skp          1
exit1           lda          bnkbyt2                   ;for alternate ram (mod by mlient1)
                eor          $d000                     ; enable.
                beq          exit2                     ;branch if not alternate ram.
                lda          altram                    ;else enable alt $d000
exit2           pla                                    ;restore return code.
                rti                                    ;re-enable interupts and return
                skp          1
mlicont         sec
                ror          mliactv                   ;indicate to interupt routines mli active.
*
***** see rev note #en3 *******
*
*******************************
rpmcont         lda          $e000                     ;preserve language card / rom
                sta          bnkbyt1                   ; orientation for proper
                lda          $d000                     ; restoration when mli exits...
                sta          bnkbyt2
                lda          ramin                     ;now force ram card on
                lda          ramin                     ; with ram write allowed.
*
*********** see rev note #en3 ************
*
******************************************
                jmp          entrymli
                page
*
* interupt exit/entry routines
*
                skp          1
irqxit          lda          intbankid                 ;determine state of ram card
irqxit0         beq          irqxit2                   ; if any.  branch if enabled.
                bmi          irqxit1                   ;branch if alternate $d000 enabled.
                lsr          a                         ;determine if no ram card present.
                bcc          romxit                    ;branch if rom only system.
                lda          romin1                    ;else enable rom first.
                bcs          romxit                    ;branch always taken...
irqxit1         lda          altram                    ;enable alternate $d000.
irqxit2         lda          #1                        ;preset bankid for rom.
                sta          intbankid                 ;(reset if ram card interupt)
romxit          lda          intareg                   ;restore accumulator...
                rti                                    ; and exit!
                skp          1
irqent          bit          ramin                     ;this entry only used when rom
                bit          ramin                     ; was enabled at time of interupt.
                jmp          irqrecev                  ; a-reg is stored at $45 in zpage.
bnkbyt1         dfb          $00
bnkbyt2         dfb          $00
                skp          1
*
*************** see rev note #36 **********************
*
*sys.rts bit ramin ;make certain language card is switched in
* jmp sys.end ;or anywhere else we need to go
*
*******************************************************
*
*
*
                ds           $bffc-*,0                 ; pad
ibakver         dfb          $00                       ; reserved
iversion        dfb          $00                       ;version # of currently running interpreter
                skp          2
kbakver         dfb          $00                       ;undefined: reserved for future use
kversion        dfb          $07                       ; Represents release 1.7
;

; ####################################################################################################
; #   END OF FILE:  GLOBALS
; #   LINES      :  244
; #   CHARACTERS :  12535
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  XDOSMLI
; ####################################################################################################

                sbtl         'prodos machine language interface'
                org          orig1
* * * * * * * * * * * * * * * * *
*    the xdos machine language  *
*         interface (mli)       *
*      system call processor    *
* * * * * * * * * * * * * * * * *
*
entrymli        cld                                    ;cannot deal with decimal mode!!!
                pla                                    ;get processor status
                sta          spare1                    ;save it on the global page temporarily
                sty          savey                     ;preserve the y and x registers.
                stx          savex
                pla                                    ;find out the address of the caller.
                sta          par
                clc                                    ;and preserve the address of the call spec.
                adc          #4
                sta          cmdadr
                pla
                sta          par+1
                adc          #0
                sta          cmdadr+1                  ;cmdadr is in the globals.
                lda          spare1
                pha
                plp                                    ;pull processor to re-enable interrupts
                cld                                    ; no decimal! (** #46 **)
                ldy          #0
                sty          serr                      ;clear any previous errors...
                iny                                    ;find out if we've got a valid command.
                lda          (par),y                   ;get command #
                lsr          a                         ;hash it to a range of 0-$1f.
                lsr          a
                lsr          a
                lsr          a
                clc
                adc          (par),y
                and          #$1f
                tax
                lda          (par),y                   ;now see if result is a valid command number.
                cmp          scnums,x                  ;should match if it is.
                bne          scnerr                    ;branch if not.
                iny                                    ;index to call spec parm list addr.
                lda          (par),y                   ;make par point to parameter count byte
                pha                                    ;  in parameter block.
                iny
                lda          (par),y
                sta          par+1
                pla
                sta          par
                ldy          #c.pcnt                   ;now make sure parameter list has the
                lda          pcntbl,x                  ;  proper number of parameters
                beq          goclock                   ;clock has 0 parameters
                cmp          (par),y
                bne          scperr                    ;report error if wrong count.
                page
                lda          scnums,x                  ;get call number again.
                cmp          #$65
                beq          special
                asl          a                         ;carry set if bfm or dev mgr.
                bpl          godevmgr
                bcs          gobfmgr
                lsr          a                         ;shift back down for interupt mgr.
                and          #$3                       ;valid calls are 0 & 1
                jsr          intmgr
                jmp          exitmli                   ;command processed, all done.
*
special         equ          *
                jmp          jspare
*
goclock         jsr          datetime                  ;go read clock.
                jmp          exitmli                   ;no errors posible!
*
godevmgr        lsr          a                         ;save command #
                adc          #1                        ;valid commands are 1 & 2
                sta          dhpcmd
                jsr          devmgr                    ;execute read or write request.
                jmp          exitmli
*
gobfmgr         lsr          a
                and          #$1f                      ;valid commands in range of 0-$13
                tax
                jsr          bfmgr                     ;go do it...
*
exitmli         lda          #0                        ;first clear bubit.
                sta          bubit                     ;(back up bit)
                ldy          serr                      ;y holds error code thru most of exit.
                cpy          #1                        ;if >0 then set carry
                tya                                    ; and set z flag.
                php                                    ;disable interupts until exit complete.
                sei
                lsr          mliactv                   ;indicate mli done.(** #46 **) (** #85 **)
                pla                                    ;save status register elswhere
                tax                                    ; until return address is placed
                lda          cmdadr+1                  ; on the stack.
                pha
                lda          cmdadr                    ;returning is done via 'rti'
                pha                                    ; so that the status register is
                txa                                    ; restored at the same time.
                pha                                    ;place status back on the stack.
                tya                                    ;return error, if any.
                ldx          savex                     ;restore x & y registers.
                ldy          savey
exitrpm         pha                                    ; (exit point for rpm **en3**)
                lda          bnkbyt1                   ;restore language card status & return.
                jmp          exit
*
gnodev          lda          #xnodrv                   ;report no device connected.
                jsr          syserr
*
scnerr          lda          #badscnum                 ;report no such command.
                bne          scerr1                    ;branch always
*
scperr          lda          #badscpcnt                ;report parameter count is invalid.
scerr1          jsr          gosyserr
                bcs          exitmli                   ;branch always taken.
*
                sbtl         'prodos device manager'
devmgr          ldy          #5                        ;the call spec for devices must
                php                                    ;do not allow interupts.
                sei
dvmgr1          lda          (par),y                   ; be passed to drivers in zero page.
                sta          dhpcmd,y                  ;dhpcmd,unitnum,bufptr,blocknum.
                dey
                bne          dvmgr1
                ldx          dbufph
                stx          usrbuf+1
                inx
                inx                                    ;add 2 for 512 byte range
                lda          dbufpl                    ;is buffer page alligned?
                beq          dvmgr2                    ;branch if it is.
                inx                                    ;else account for 3-page straddle...
dvmgr2          jsr          vldbuf1                   ;make sure user is not conflicting
                bcs          dvmgrerr                  ; with protected ram
                jsr          dmgr                      ;call internal entry for device dispatch.
                bcs          dvmgrerr                  ;branch if error occured.
                plp
                clc                                    ;make sure carry is clear (no error)
gl.rts          rts
dvmgrerr        plp                                    ;restore interupt status.
gosyserr        jsr          syserr
*
*
*  NOTE: interrupts must always be off when entering here
*
dmgr            lda          unitnum                   ;get device number.
                and          #$f0                      ;strip misc lower nibble
                sta          unitnum                   ;  and save it back.
                lsr          a                         ;use as index to device table.
                lsr          a
                lsr          a
                tax
                lda          devadr01,x                ;fetch driver address.
                sta          goadr
                lda          devadr01+1,x
                sta          goadr+1
                jmp          (goadr)                   ;goto driver (or error if no driver)
                nop
                nop
                nop
                rts
*
                sbtl         'prodos interrupt manager'
intmgr          equ          *
                sta          intcmd                    ;allocate intrupt or deallocate?
* -------------------- see rev note 20 ---------------------------
***************** see rev note #en3 *****************
                cmp          #2                        ;alloc & dealloc = 0 & 1; 2 = atalk
                bcc          intmgr1
                jsr          dobus                     ; go set up and call atp drivers.
                bcs          interr1                   ;signify error
                rts
intmgr1         equ          *
* ---------------------------------------------------------------
                lsr          a                         ;(acc=0, carry set=dealloc)
                bcs          dealcint                  ;branch if deallocation.
                ldx          #3                        ;test for a free interupt space in table.
alcint          lda          intrupt1-2,x              ;test high addr for zero.
                bne          alcint1                   ;branch if spot occupied.
                ldy          #c.intadr+1               ;fetch address of routine.
                lda          (par),y                   ;must not be in zero page!!!!
                beq          badint                    ;branch if the fool tried it.
                sta          intrupt1-2,x              ;save high address
                dey
                lda          (par),y
                sta          intrupt1-3,x              ;and low address.
                txa                                    ;now return interupt # in range of 1 to 4.
                lsr          a
                dey
                sta          (par),y                   ;pass back to user.
                clc                                    ;indicate success!
                rts
*
alcint1         inx
                inx                                    ;bump to next lower priority spot.
                cpx          #$b                       ;are all four allocated already?
                bne          alcint                    ;branch if not.
*
                lda          #intblful                 ;return news that four devices are active.
                bne          interr1
*
badint          lda          #badlstcnt                ;report invalid parameter.
interr1         jsr          syserr
*
*
dealcint        ldy          #c.intnum                 ;zero out interupt vector.
                lda          (par),y                   ;but make sure it is valid #
                beq          badint                    ;branch if it's <1
                cmp          #5                        ; or >4
                bcs          badint
                asl          a
                tax
                lda          #0                        ;now zip it.
                sta          intrupt1-2,x
                sta          intrupt1-1,x
                clc
                rts
                page
irqrecev        equ          *
                lda          $45                       ;get acc from 0-page where old rom put it
                sta          intareg
                stx          intxreg                   ;entry point on ram card interupt
                sty          intyreg
                tsx
                stx          intsreg
                lda          irqflag                   ;irq flag byte = 0 if old roms
                bne          irqrcv1                   ;  and 1 if new roms
                pla
                sta          intpreg
                pla
                sta          intaddr
                pla
                sta          intaddr+1
irqrcv1         txs                                    ;restore return addr & p-reg to stack
                lda          $7f8                      ;set up to re-enable $cn00 rom.
                sta          irqdev+2
                tsx                                    ;make sure stack has room for 16 bytes
                bmi          nostsve                   ;branch if stack safe.
                ldy          #$f
stksve          pla
                sta          svstack,y
                dey
                bpl          stksve
nostsve         ldx          #$fa                      ;save 6 bytes of zero page
zpgsve          lda          $0,x
                sta          svzerop-$fa,x
                inx
                bne          zpgsve
*
* poll interupt routines for a claimer.
*
                lda          intrupt1+1                ;test for valid routine.
                beq          intr2                     ;branch if no routine.
                jsr          goint1
                bcc          irqdone
intr2           lda          intrupt2+1                ;test for valid routine.
                beq          intr3                     ;branch if no routine.
                jsr          goint2                    ;execute routine.
                bcc          irqdone
intr3           lda          intrupt3+1                ;test for valid routine.
                beq          intr4                     ;branch if no routine.
                jsr          goint3
                bcc          irqdone
intr4           lda          intrupt4+1                ;test for valid routine.
                beq          irqdeath
                jsr          goint4                    ;execute routine.
                bcc          irqdone
*
**************** see rev note #en3 **************
*
* the following code pre-installs the appletalk interrupt handler.
* this is done so as not to take up a user interrupt space.
* note that registers are saved and restored by prodos.
*
*************************************************
*
*************** see rev note #35 *************************
irqdeath        inc          irqcount                  ; allow 255 unclaimed interrupts before
                bne          irqdone                   ; going to system death...
**********************************************************
*
                lda          #badirq                   ;kill the system, no one claimed the interupt.
                jsr          sysdeath
*
*
irqdone         ldx          #$fa
irqdne1         lda          svzerop-$fa,x             ;restore zero page stuff.
                sta          $0,x
                inx
                bne          irqdne1
                ldx          intsreg                   ;test for necessity of restoring stack elements.
                bmi          irqdne3
                ldy          #$00
irqdne2         lda          svstack,y
                pha
                iny
                cpy          #$10
                bne          irqdne2
irqdne3         equ          *
                lda          irqflag                   ;check for old roms
                bne          irqdne                    ;branch if new roms
                ldy          intyreg                   ;restore registers.
                ldx          intxreg
                lda          $cfff                     ;re-enable i/o card
irqdev          lda          $c100                     ;warning, self modified.
                lda          irqdev+2                  ;restore device id
                sta          $7f8                      ;just in case...
irqdne          jmp          irqxit                    ;do necessary bank switches and return.
*
irqflag         dfb          0                         ;irq flag byte. 0=old roms; 1=new roms
irqcount        db           0                         ; unclaimed interrupt counter.(note #35)
*
goint1          jmp          (intrupt1)
goint2          jmp          (intrupt2)
goint3          jmp          (intrupt3)
goint4          jmp          (intrupt4)
                page
*
syserr1         sta          serr
                pla
                pla                                    ;pop 1 level of return.
                lda          serr
                sec
                rts
*
line23          equ          $750
line24          equ          $7d0
*
*
*************** see rev note #36 **************************
*
*sys.end lda #0 ;no error code, intentional cold start needed
sysdeath1       tax                                    ;system death!!!
                sta          $c00c                     ;force 40 columns on rev-e.
                lda          $c051                     ; text mode on.
*
**************** see rev note #61 **************************
*
                lda          cortflag                  ;check if we're on a cortland
                beq          nosuphires                ;if not, don't touch shires switch
                lda          #0                        ;jam all bits off in shires video byte
                sta          $c029                     ;force off super hires
nosuphires      equ          *
*
************************************************************
*
* lda $c053 ; go to mixed mode (if above switch was for graphics!)
                lda          $c054                     ; display page 1 on.
* lda $c056 ; go to low res mode (if graphics enabled).
                ldy          #$27                      ;move 40 characters
dsdeath         lda          #$a0                      ;blank second to the bottom line
                sta          line23,y
                lda          death,y
                sta          line24,y
                dey
                bpl          dsdeath
* txa
* beq halt
* lda #'-'+$80
* sta line24+$21
* lda #'e'+$80 ;put err in death line if
* sta line24+$22 ;  sysdeath caused by an error
* lda #'r'+$80
* sta line24+$23
* sta line24+$24
* txa
* lsr a
* lsr a
* lsr a
* lsr a
* ora #$b0
* cmp #$ba
* bcc pq1 ;branch if not >9
* adc #$6 ;bump to alpha a-f
*pq1 sta line24+$26
***********************************************************
                txa
                and          #$f
                ora          #$b0
                cmp          #$ba
                bcc          pq                        ;branch if not >9
                adc          #$6                       ;bump to alpha a-f
pq              sta          line24+$27
halt            jmp          halt                      ;hold forever.
*

; ####################################################################################################
; #   END OF FILE:  XDOSMLI
; #   LINES      :  440
; #   CHARACTERS :  21459
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  BFMGR
; ####################################################################################################

                sbtl         'prodos block file manager'
bfmgr           stx          command                   ;what call?
                lda          disptch,x                 ;translate into command address
                asl          a                         ;(bit 7 indicates a pathname to preprocess)
                sta          cmdtemp
                and          #$3f                      ;(bit 6 is refnum preprocess, 5 is for time, so strip em.)
                tax
                lda          cmdtable,x                ;move address for indirect jump.
                sta          goadr
                lda          cmdtable+1,x              ;(high byte)
                sta          goadr+1
                lda          #$20                      ; init "backup bit flag"
                sta          bkbitflg                  ; to say "file modified"
                bcc          nopath
                jsr          setpath                   ;go process pathname before calling command
                bcs          errorsys                  ; branch if bad name.
*
******************** see rev note #en2 *******************
*
**************************************************************
nopath          asl          cmdtemp                   ;test for refnum preprocessing
                bcc          nopreref
                jsr          findfcb                   ;go set up pointers to fcb and vcb of this file.
                bcs          errorsys                  ;branch if any errors are encountered.
nopreref        asl          cmdtemp                   ;lastly check for necessity of time stamp.
                bcc          execute
                jsr          datetime                  ;(no error posible)
execute         jsr          gocmd                     ;execute command
                bcc          goodop                    ;branch if successful
*
errorsys        jsr          syserr
goodop          rts                                    ; good return
*
gocmd           jmp          (goadr)
                page
setpath         equ          *
                ldy          #c.path                   ;index to pathname pointer
                lda          (par),y                   ;get low pointer addr.
                sta          tpath
                iny
                lda          (par),y                   ; and hi pointer addr.
                sta          tpath+1
*
synpath         equ          *                         ;entry used by rename for second pathname.
                ldx          #0                        ;x register is used as index to pathbuf
                ldy          #0                        ;y register is index to input pathname.
                stx          prfxflg                   ;assume prefix is in use.
                stx          pathbuf                   ;mark pathbuf to indicate nothing processed.
                lda          (tpath),y                 ;validate pathname length>0, and <65
                beq          errsyn
                cmp          #$41
                bcs          errsyn
                sta          pathcnt                   ;this is used to compare for
                inc          pathcnt                   ; end of pathname processing.
                iny                                    ;now check for full pathname...
                lda          (tpath),y                 ;(full name if starts with "/".)
                ora          #$80
                cmp          #$af
                bne          spath2                    ;branch if prefix appended
                sta          prfxflg                   ;set prefix flag to indicate prefix not used.
                iny                                    ;index to first charcter of pathname.
*
spath2          equ          *
                lda          #$ff                      ;set current position of pathbuf
                sta          pathbuf,x                 ; to indicate end of pathname.
                sta          namcnt                    ;also indicate no characters processed in local name.
                stx          namptr                    ;preserve pointer to local name length byte.
spath3          equ          *
                cpy          pathcnt                   ;done with pathname processing?
                bcs          endpath
                lda          (tpath),y                 ;get charcter
                and          #$7f                      ;we're not interested in high order bit.
                inx                                    ;prepare for next character.
                iny
                cmp          #$2f                      ;is it delimiter "/"?
                beq          endname                   ;branch if it is.
                cmp          #$61                      ;is it lower case character?
                bcc          notlower                  ;branch if not.
                and          #$5f                      ;upshift to upper case
notlower        sta          pathbuf,x                 ;store charcter.
                inc          namcnt                    ;is it the first of a local name?
                bne          notfrst                   ;branch if not.
                inc          namcnt                    ;kick count to 1
                bne          tstalfa                   ;first char. must be alpha (branch always taken).
*
notfrst         cmp          #$2e                      ;is it "."?
                beq          spath3                    ;it's ok if it is, do next char.
                cmp          #$30                      ;is it at least "0"?
                bcc          errsyn                    ;report syntax error if not.
                cmp          #$3a                      ;is it numeric?
                bcc          spath3                    ;ok if it is, do next character.
tstalfa         equ          *
                cmp          #$41                      ;is it at least an "a"?
                bcc          errsyn                    ;report err if not.
                cmp          #$5b                      ;is it g.t. "z"?
                bcc          spath3                    ;get next char if valid alpha.
*
errsyn          sec                                    ;make sure carry set.
                lda          #badpath
                rts                                    ;report error.
*
endpath         lda          #0                        ;end pathname with 0.
                bit          namcnt                    ;also make sure name count is positive.
                bpl          epath2
                sta          namcnt
                dex
epath2          inx
                sta          pathbuf,x
                beq          errsyn                    ;report error if "/" only
                stx          pathcnt                   ;save true length of pathname.
                tax                                    ;x=0 causes end of process, after endname.
*
endname         lda          namcnt                    ;validate local name <16
                cmp          #$10
                bcs          errsyn
                stx          tempx                     ;save current pointer.
                ldx          namptr                    ;get index to beginning of local name.
                sta          pathbuf,x                 ;save local name's length.
                ldx          tempx                     ;restore x
                bne          spath2                    ;branch if more names to process.
                clc                                    ;indicate success!
                lda          prfxflg                   ;but make sure all pathnames are
                bne          en1                       ; prefixed or begin with a "/".
                lda          newpfxptr                 ; must be non zero
                beq          errsyn
en1             rts
*
                page
setprefx        jsr          setpath                   ;call is made here so a 'nul' path may be detected.
                bcc          setprfx1                  ;branch if pathname ok
                ldy          pathbuf                   ;was it a nul pathname?
                bne          pfxerr                    ;branch if true syntax error.
                jsr          stypfx                    ;indicate nul prefix
                clc                                    ;no error.
                rts
*
setprfx1        equ          *
                jsr          findfile                  ;go find specified prefix directory.
                bcc          setprfx2                  ;branch if no error
                cmp          #badpath
                bne          pfxerr                    ;branch if error is real (not root dir)
setprfx2        lda          dfil+d.stor               ;make sure last local name is directory type.
                and          #$d0                      ;(either root or sub)
                eor          #$d0                      ;is it a directory?
                bne          ptyperr                   ;report wrong type.
                ldy          prfxflg                   ;new or appended prefix?
                bne          setprfx3
                lda          newpfxptr                 ;append new prefix to old.
setprfx3        tay
                sec                                    ;find new beginning of prefix.
                sbc          pathcnt
                cmp          #$c0                      ;too long?
                bcc          errsyn                    ;report it if so.
                tax
                jsr          stapfx
                lda          d.dev                     ;save device number.
                sta          p.dev
                lda          dfil+d.frst               ; and addr of first block.
                sta          p.blok
                lda          dfil+d.frst+1
                sta          p.blok+1
movprfx         lda          pathbuf,y
                sta          pathbuf,x
                iny
                inx
                bne          movprfx
                clc                                    ;indicate good prefix.
                rts
*
ptyperr         lda          #typerr                   ;report not a directory.
pfxerr          sec                                    ;indicate error
                rts
*
*
                page
*
getprefx        clc                                    ;calculate how big a buffer is needed to
                ldy          #c.path                   ;get index to users pathname buffer
                lda          (par),y
                sta          usrbuf
                iny
                lda          (par),y
                sta          usrbuf+1
                lda          #0                        ;set buf length at max.
                sta          cbytes+1
                lda          #$40                      ;(64 characters max).
                sta          cbytes
                jsr          valdbuf                   ;go validate prefix buffer addr.
                bcs          pfxerr
                ldy          #0                        ;y is indirect index to user buffer.
                lda          newpfxptr                 ;get address of beginning of prefix
                tax
                beq          nulprfx                   ;branch if nul prefix.
                eor          #$ff                      ;get total length of prefix
                adc          #2                        ;add 2 for leading and trailing slashes.
nulprfx         sta          (usrbuf),y                ;store length in users buffer.
                beq          gotprfx                   ;branch if nul prefix.
sendprfx        iny                                    ;bump to next user buf loc.
                lda          pathbuf,x                 ;get next char of prefix.
sndlimit        sta          (usrbuf),y                ;give character to user.
                and          #$f0                      ;check for length descriptor
                bne          sndpfx1                   ;branch if regular character
                lda          #$2f                      ;otherwise, substitute a slash "/".
                bne          sndlimit                  ;branch always.
*
sndpfx1         inx
                bne          sendprfx                  ;branch if more to send.
                iny
                lda          #$2f                      ;end with "/"
                sta          (usrbuf),y
gotprfx         clc                                    ;indicate no error.
                rts
                page
findfcb         ldy          #c.refnum                 ;index to reference number
                lda          (par),y                   ;is it a valid file number?
                beq          reefer                    ;must not be 0!
                cmp          #9                        ;must be 1 to 8 only.
                bcs          reefer                    ;user must be stoned...
                pha
                sbc          #0                        ;(actually subtracts 1).
                lsr          a                         ;shift low 3 bits to high bits.
                ror          a
                ror          a
                ror          a                         ;effective multiply by 32.
                sta          fcbptr                    ;latter used as an index to fcb.
                tay                                    ; like now.
                pla                                    ;restore refnum in acc.
                cmp          fcb+fcbrefn,y             ;is it an open reference?
                bne          errnoref                  ;branch if not.
*
fndfcbuf        lda          fcb+fcbfbuf,y             ;get page addr. of file buffer.
                jsr          getbufadr                 ;get files address into bufaddrl&h
                ldx          bufaddrh                  ;(y=fcbptr preserved)
                beq          fcbdead                   ;report fcb screwed up!!!
                stx          datptr+1                  ;save pointer to data area of buffer.
                inx
                inx                                    ;index block always 2 pages after data.
                stx          tindx+1
                lda          fcb+fcbdevn,y             ;also set up device number.
                sta          devnum
                lda          bufaddrl
                sta          datptr
                sta          tindx                     ;index and data buffers always on page boundaries.
*
fndfvol         tax                                    ;search for associated vcb.
                lda          vcb+vcbdev,x
                cmp          fcb+fcbdevn,y             ;is this vcb the same device?
                beq          tstvopen                  ;if it is, make sure volume is active.
*
nxtfvol         txa                                    ;adjust index to next vcb.
                clc
                adc          #vcbsize
                bcc          fndfvol                   ;loop until volume found.
                lda          #vcberr                   ;report open file has no volume...
                jsr          sysdeath                  ; and kill the system.
*
fcbdead         lda          #fcberr                   ;report fcb trashed!
                jsr          sysdeath                  ; and kill the system.
*
tstvopen        lda          vcb,x                     ;make sure this vcb is open
                beq          nxtfvol                   ;branch if it is not active.
                stx          vcbptr                    ;save pointer to good vcb.
                clc                                    ;indicate all is well.
                rts
*
errnoref        lda          #0                        ;drop a zero into this fcb to
                sta          fcbptr+fcbrefn,y          ; show free fcb
*
reefer          lda          #badrefnum                ;tell user that requested refnum
                sec                                    ; is illegal (out of range) for this call.
                rts
*
*
online          jsr          mvdbufr                   ;move user specified buffer pointer to usrbuf.
                lda          #0                        ;figure out how big buffer has to be.
                sta          cbytes
                sta          cbytes+1
                ldy          #c.devnum
                lda          (par),y                   ;if zero then cbytes=$100, else =$010 for one device.
                beq          olin1                     ;branch if all devices.
                lda          #$10
                sta          cbytes
                bne          olin2
olin1           lda          #1                        ;allow for up to 16 devices.
                sta          cbytes+1
olin2           jsr          valdbuf                   ;go validate buffer range against allocated memory.
                bcs          onlinerr
                lda          #0                        ;zero out user buffer space.
                ldy          cbytes
olin3           dey
                sta          (usrbuf),y                ;zero either 16 or 256 bytes.
                bne          olin3                     ;branch if more to zero.
                sta          namptr                    ;use namptr as pointer to user buffer.
                ldy          #c.devnum                 ;get device number again.
                lda          (par),y
                and          #$f0
                bne          online1                   ;branch if only 1 device to process.
                jsr          mvdevnums                 ;get list of currently recognized devices.
olin4           stx          tempx                     ;save index to last item on list.
                lda          loklst,x                  ;get next device #
                jsr          online1                   ;log this volume and return it's name to user.
olin5           lda          namptr                    ;bump pointer for next device.
                clc
                adc          #$10
                sta          namptr
                ldx          tempx                     ;get index to device list.
                dex                                    ;index to next device
                bpl          olin4                     ;branch if there is another device.
                lda          #0                        ;no errors for muliple on-line.
                clc                                    ;indicate good on all volumes.
onlinerr        rts
*
                page
online1         sta          devnum                    ;save desired device to look at.
                jsr          fnddvcb                   ;see if it has already been logged in.
                bcs          olinerr1                  ;branch if vcb is full
                ldx          #0                        ;read in root (volume) directory.
                lda          #2
                jsr          rdblk                     ;read it into general purpose buffer.
                ldx          vcbptr                    ; use x as an index to the vcb entry.
*------------------- see rev note #28 ----------------------------
*
* this fix is to remove vcb entries that correspond to devices that
* are no longer in the device list (i.e. removed by the user).
*
                bcc          volfound                  ; branch if the read was ok.
                tay                                    ; save off error value in y.
                lda          vcb+vcbstat,x             ; don't take the vcb off line if
                bne          rtrnerr                   ; there are active files present!
                sta          vcb,x                     ; now take the volume off line.
                sta          vcb+vcbdev,x              ;
rtrnerr         tya                                    ; now return error to accumulator.
                bcs          olinerr1                  ;branch if unable to read.
volfound        equ          *
*-----------------------------------------------------------------
                lda          vcb,x                     ;has it been logged in before?
                beq          olin11                    ;branch if not.
                lda          vcb+vcbstat,x             ;it has, are there active files?
                bmi          olin12                    ;branch if the volume is currently busy.
olin11          jsr          logvcb1                   ;go log it in.
                bcs          olinerr1                  ;branch if there is some problem (like notsos).
                lda          #dupvol                   ;anticipate a duplicate active volume exists.
                bit          duplflag
                bmi          olinerr1                  ;branch if we guessed right.
olin12          ldx          vcbptr                    ;restore vcbptr just in case we lost it.
                jsr          cmpvcb                    ;does read in volume compare with logged volume?
                lda          #dswtched                 ;anticipate wrong volume mounted in active device.
                bcc          olin13                    ;branch if no problem!
olinerr1        pha                                    ;save error code.
                jsr          svdevn                    ;tell user what device we looked at.
                pla                                    ;get error code again
                iny                                    ;tell user what error was encountered on this device
                sta          (usrbuf),y
                cmp          #dupvol                   ;was it a duplicate volume error?
                bne          olinerr2                  ;branch if not,
                iny                                    ;otherwise tell user which other device has same name.
                ldx          vcbentry
                lda          vcb+vcbdev,x
                sta          (usrbuf),y
                lda          #0                        ;clear duplicate flag.
                sta          duplflag
                lda          #dupvol                   ;restore error code.
olinerr2        sec                                    ;indicate error.
                rts
*
olin13          lda          vcb,x                     ;get volume name count
                sta          namcnt
                ldy          namptr                    ;index to user's buffer
olin14          lda          vcb,x                     ;move name to user's buffer
                sta          (usrbuf),y
                inx
                iny
                dec          namcnt                    ;loop until all characters moved.
                bpl          olin14
svdevn          ldy          namptr                    ;index to first byte of this entry.
                lda          devnum                    ;put device number in upper nibble of this byte.
                ora          (usrbuf),y                ;lower nibble is name length.
                sta          (usrbuf),y
                clc                                    ;indicate no errors.
                rts
*

; ####################################################################################################
; #   END OF FILE:  BFMGR
; #   LINES      :  410
; #   CHARACTERS :  24879
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  CREATE
; ####################################################################################################

                page
create          jsr          lookfile                  ;check for duplicate / get free entry
                bcs          tstfnf                    ;error code in acc may be 'file not found'
                lda          #duperr                   ;tell em a file of that name already exists
crerr1          sec                                    ;indicate error encountered
                rts                                    ;return error in acc.
*
tstfnf          cmp          #fnferr                   ;'file not found' is what we want
                bne          crerr1                    ;pass back other error.
                ldy          #c.fkind                  ;test for "tree" or directory file.
                lda          (par),y                   ;no other kinds are legal.
                cmp          #$4                       ;is it seed, sapling, or tree?
                bcc          tstdspc                   ;branch if it is.
                cmp          #$d
                bne          ctyperr                   ;report type error if not directory.
tstdspc         lda          devnum                    ;before proceeding, make sure destination device
                jsr          twrprot1                  ; is not write protected...
                bcs          crtn
                lda          nofree                    ;is there space in directory to add this file?
                beq          xtndir                    ;branch if not.
                jmp          creat1                    ;otherwise, go create file.
*
ctyperr         lda          #typerr
                sec                                    ;indicate error
crtn            rts
*
xtndir          lda          own.blok                  ;before extending directory,
                ora          own.blok+1                ; make sure it is a sub directory!!!
                bne          xtndir1
                lda          #dirfull                  ;otherwise report directory full error.
                sec
                rts
*
xtndir1         lda          bloknml                   ;preserve disk address of current (last)
                pha
                lda          bloknmh                   ; directory link, before allocating an
                pha                                    ; extend block.
                jsr          alc1blk                   ;allocate a block for extending directory.
                tax                                    ;save acc for now.
                pla
                sta          bloknmh                   ;restore block addr of directory stuff in gbuf.
                pla
                sta          bloknml
                txa                                    ;restore acc.
                bcs          crtn                      ;branch if unable to allocate.
                sta          gbuf+2                    ;save low block address in current directory
                sty          gbuf+3                    ;and hi adr too
                jsr          wrtgbuf                   ;go update dir. block with new link.
                bcs          crtn                      ;(report any errors.)
                ldx          #1
swpbloks        lda          bloknml,x                 ;now prepare new directory block.
                sta          gbuf,x                    ;use current block as back link.
                lda          gbuf+2,x
                sta          bloknml,x                 ;and save new block as next to be writen.
                dex
                bpl          swpbloks
                inx                                    ;now x=0
                txa                                    ; and a=0 too.
clrdir          sta          gbuf+2,x
                sta          gbuf+$100,x
                inx
                bne          clrdir
                jsr          wrtgbuf                   ;write prepared directory extention.
                bcs          crtn                      ;report errors.
*
                lda          own.blok
                ldx          own.blok+1
                jsr          rdblk                     ;read in 'parent' directory block.
                ldx          own.ent                   ;prepare to calculate entry address.
                lda          #gbuf/256
                sta          drbufph
                lda          #4
ocalc           clc
                dex                                    ;has entry adr. been computed
                beq          ocalc1                    ;branch if yes.
                adc          own.len                   ;bump to next entry adr.
                bcc          ocalc
                inc          drbufph                   ;entry must be in second 256 of block.
                bcs          ocalc                     ;branc always.
ocalc1          sta          drbufpl
                ldy          #d.usage                  ;index to block count.
ocalc2          lda          (drbufpl),y
                adc          dinctbl-d.usage,y         ;add 1 to block count and
                sta          (drbufpl),y
                iny
                tya                                    ; $200 to the directory's end of file.
                eor          #d.eof+3                  ;done with usage/eof update?
                bne          ocalc2                    ;branch if not.
                jsr          wrtgbuf                   ;go update parent.
                bcs          crerr2
                jmp          create
*
*
zgbuf           lda          #0                        ;zero out gbuf.
                tax
clrgbuf         sta          gbuf,x
                sta          gbuf+$100,x               ;first zero out data block of file.
                inx
                bne          clrgbuf                   ;loop until zipped!
crerr2          rts                                    ;report errors...
*
creat1          equ          *
                jsr          zgbuf                     ;zero out gbuf.
                ldy          #c.time+1                 ;move user specified date/time
cmvtime         lda          (par),y                   ; to directory entry.
                sta          dfil+d.credt-c.date,y
                txa                                    ;if all four bytes of date/time are zero
                ora          (par),y                   ; then use built in date/time.
                tax
                dey                                    ;have all four bytes been moved and tested?
                cpy          #c.fkind
                bne          cmvtime                   ;branch if not.
                txa                                    ;does user want default time?
                bne          cmvname                   ;branch if not.
                ldx          #3
mvdftime        lda          datelo,x                  ;move current default date/time.
                sta          dfil+d.credt,x
                dex
                bpl          mvdftime
*
cmvname         lda          (par),y                   ;(y is pointing at fkind.)
                cmp          #4
                lda          #$10                      ;assume tree type.
                bcc          csvfkind
                lda          #$d0                      ;it is directory since file kind has already been verified.
csvfkind        ldx          namptr                    ;get index to 'local' name of pathname.
                ora          pathbuf,x                 ;combine file kind with name length.
                sta          dfil+d.stor               ;(sos calls this 'storage type')
                and          #$f                       ;strip back to name length.
                tay                                    ;and use as count-down for move.
                clc
                adc          namptr                    ;calculate end of name.
                tax
*
crname          lda          pathbuf,x                 ;now move local name as filename.
                sta          dfil+d.stor,y
                dex
                dey                                    ;all characters transfered?
                bne          crname                    ;branch if not.
*
                ldy          #c.attr                   ;index to 'access' parameter.
                lda          (par),y
                sta          dfil+d.attr
                iny                                    ;also move 'file identification'
                lda          (par),y
                sta          dfil+d.filid
cmvauxid        iny                                    ; and finally, the auxillary identifcation bytes.
                lda          (par),y
                sta          dfil+d.auxid-c.auxid,y
                cpy          #c.auxid+1
                bne          cmvauxid
                lda          xdosver                   ;save current xdos version number.
                sta          dfil+d.sosver
                lda          compat                    ;and backward compatiblity number.
                sta          dfil+d.comp
                lda          #1                        ;usage is always 1 block.
                sta          dfil+d.usage
                lda          d.head                    ;place back pointer to header block
                sta          dfil+d.dhdr
                lda          d.head+1
                sta          dfil+d.dhdr+1
                lda          dfil+d.stor               ;get storage type again.
                and          #$e0                      ;is it a directory
                beq          cralcblk                  ;branch if seed file.
                ldx          #$1e                      ;move header to data block.
cmvheadr        lda          dfil+d.stor,x
                sta          gbuf+4,x
                dex
                bpl          cmvheadr
                eor          #$30                      ;($dn->$en) last one is fkind/namlen,
                sta          gbuf+4                    ; make it a directory header mark
                ldx          #7                        ;now overwrite password area and other header info.
cmvpass         lda          pass,x
                sta          gbuf+4+$10,x
                lda          xdosver,x
                sta          gbuf+4+$1c,x
                dex
                bpl          cmvpass
*
                ldx          #2                        ;and include info about 'parent directory.
                stx          dfil+d.eof+1
cmvparnt        lda          d.entblk,x
                sta          gbuf+4+$23,x
                dex
                bpl          cmvparnt
                lda          h.entln                   ;lastly the length of parent's dir entries
                sta          gbuf+4+$26
*
cralcblk        jsr          alc1blk                   ;get address of file's data block.
                bcs          crerr3                    ;branch if error encountered.
                sta          dfil+d.frst
                sty          dfil+d.frst+1
                sta          bloknml
                sty          bloknmh
                jsr          wrtgbuf                   ;go write data block of file.
                bcs          crerr3
                inc          h.fcnt                    ;add 1 to total # of files in this directory
                bne          credone
                inc          h.fcnt+1
credone         jsr          drevise                   ;go revise directories with new file.
                bcs          crerr3
                jmp          upbmap                    ;lastly, update volume bitmap.
*
entcalc         lda          #gbuf/256                 ;set high address of directory entry index pointer
                sta          drbufph
                lda          #4                        ;calculate address of entry based
                ldx          d.entnum                  ; on the entry number
ecalc0          clc
ecalc1          dex                                    ;addr=gbuf+((entnum-1)*entlen)
                beq          ecalc2
                adc          h.entln
                bcc          ecalc1
                inc          drbufph                   ;bump hi address
                bcs          ecalc0                    ;branch always.
*
ecalc2          sta          drbufpl                   ;save newly calculated low address
crerr3          equ          *                         ;return errors
derror2         rts
                page
drevise         lda          datelo                    ; if no clock,
                beq          drevise1                  ; then don't touch mod t/d
                ldx          #3                        ;move last modification date/time to entry being updated.
modtime         lda          datelo,x
                sta          dfil+d.moddt,x
                dex
                bpl          modtime
*
drevise1        lda          dfil+d.attr               ; mark entry as backupable
                ora          bkbitflg                  ; bit 5 = backup needed bit
                sta          dfil+d.attr
                lda          d.dev                     ;get device number of directory
                sta          devnum                    ; to be revised.
                lda          d.entblk                  ;and address of directory block
                ldx          d.entblk+1
                jsr          rdblk                     ;read block into general purpose buffer.
                bcs          crerr3
                jsr          entcalc                   ;fix up pointer to entry location within gbuf.
                ldy          h.entln                   ;now move 'd.' stuff to directory.
                dey
mvdent          lda          dfil+d.stor,y
                sta          (drbufpl),y
                dey
                bpl          mvdent
                lda          d.head                    ;is the entry block the same as the
                cmp          bloknml                   ; entry's header block?
                bne          sventdir                  ;no, save entry block
                lda          d.head+1                  ;maybe, test high addresses
                cmp          bloknmh
                beq          uphead                    ;branch if they are the same block.
sventdir        jsr          wrtgbuf                   ;write updated directory block
                bcs          derror2                   ;return any error.
                lda          d.head                    ;get address of header block
                ldx          d.head+1
                jsr          rdblk                     ;read in header block for modification
                bcs          derror2
uphead          ldy          #1                        ;update current number of files in this directory
uphed1          lda          h.fcnt,y
                sta          gbuf+hcent+4,y            ;(current entry count)
                dey
                bpl          uphed1
                lda          h.attr                    ;also update header's attributes.
                sta          gbuf+hattr+4
                jsr          wrtgbuf                   ;go write updated header
                bcs          derror1
                page
ripple          lda          gbuf+4                    ;test for 'root' directory
                and          #$f0                      ; if it is root, then directory revision is complete.
                eor          #$f0                      ;(leaves carry clear)
                beq          drvisdne                  ;branch if ripple done.
                lda          gbuf+hrent+4              ;get entry number
                sta          d.entnum
                lda          gbuf+hreln+4              ; and the length of entries in that dir
                sta          h.entln
                lda          gbuf+hrblk+4              ;get addr of parent entry's dir block.
                ldx          gbuf+hrblk+5
                jsr          rdblk                     ;read that sucker in.
                bcs          derror1
                jsr          entcalc                   ;get indirect pointer to parent entry in gbuf
                lda          datelo                    ; don't touch mod
                beq          rupdate                   ; if no clock. . .
                ldx          #3                        ;now update the modification date and time for this entry too.
                ldy          #d.moddt+3
riptime         lda          datelo,x
                sta          (drbufpl),y
                dey
                dex
                bpl          riptime                   ;move all for bytes...
rupdate         jsr          wrtgbuf                   ;write updated entry back to disk. (assumes bloknm undisturbedd)
                bcs          derror1                   ;give up on any error.
                ldy          #d.dhdr                   ;now compare current block number to this
                lda          (drbufpl),y               ; entry's header block
                iny
                cmp          bloknml                   ;are low addresses the same?
                sta          bloknml                   ;(save it in case it's not)
                bne          ripple2                   ;branch if entry does not reside in same block as header.
                lda          (drbufpl),y               ;check high address just to be sure.
                cmp          bloknmh
                beq          ripple                    ;they are the same, continue ripple to root directory.
ripple2         lda          (drbufpl),y               ;they aren't the same, read in this directory's header.
                sta          bloknmh
                jsr          rdgbuf
                bcc          ripple                    ;continue if read was good.
derror1         equ          *
                rts
                page
*
tsterr          lda          #notsos                   ;not tree or directory- not a recognized type!
                sec
                rts                                    ;do nothing.
*
*
tstsos          lda          gbuf                      ;test sos stamp
                cmp          sostmpl
                bne          tsterr
                lda          gbuf+1
                cmp          sostmph
                bne          tsterr
                lda          gbuf+4                    ;test for header
                and          #$e0
                cmp          #hedtyp*16
                bne          tsterr                    ;branch if not sos header (no error number)
drvisdne        clc                                    ;indicate no error./
                rts
*

; ####################################################################################################
; #   END OF FILE:  CREATE
; #   LINES      :  324
; #   CHARACTERS :  18510
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  FNDFIL
; ####################################################################################################

                page
*
*
findfile        jsr          lookfile                  ;see if file exists
                bcs          nofind                    ;branch if an error was encountered
moventry        ldy          h.entln                   ;move entire entry info to a safe area
movent1         lda          (drbufpl),y
                sta          dfil+d.stor,y
                dey
                bpl          movent1
                lda          #0                        ;to indicate all is well
nofind          rts                                    ;return condition codes.
                page
*
lookfile        jsr          preproot                  ;find volume and set up other boring stuff
                bcs          fnderr                    ;pass back any error encountered
                bne          lookfil0                  ;branch if more than root.
                lda          #<gbuf                    ; otherwise, report a badpath error
                sta          drbufph                   ;(but first create a phantom entry for open)
                lda          #4
                sta          drbufpl
                ldy          #d.auxid                  ;first move in id, and date stuff.
phantm1         lda          (drbufpl),y
                sta          dfil,y
                dey
                cpy          #d.credt-1
                bne          phantm1
phantm2         lda          rootstuf-d.filid,y
                sta          dfil,y
                dey
                cpy          #d.filid-1
                bne          phantm2
                lda          #dirtyp*$10               ;fake directory file
                sta          dfil+d.stor
                lda          #badpath                  ;(carry is set)
                rts
*
*
lookfil0        lda          #0                        ;reset free entry indicator
                sta          nofree
                sec                                    ;indicate that the directory to be searched has header in this block
lookfil1        lda          #0                        ;reset entry counter
                sta          totent
                jsr          looknam                   ;look for name pointed to by pnptr
                bcc          namfound                  ;branch if name was found.
                lda          entcntl                   ;have we looked at all of the
                sbc          totent                    ; entries in this directory?
                bcc          dcrenth                   ;maybe, check hi count.
                bne          lookfil2                  ;no, read next directory block
                cmp          entcnth                   ;has the last entry been looked at (acc=0)
                beq          errfnf                    ;yes, give 'file not found' error.
                bne          lookfil2                  ;branch always.
dcrenth         dec          entcnth                   ;should be at least 1
                bpl          lookfil2                  ;(this should be branch always...)
errdir          lda          #direrr                   ;report directory messed up.
fnderr          sec                                    ;indicate error has been encountered.
                rts
*
                page
lookfil2        sta          entcntl                   ;keep running count
                lda          #<gbuf                    ;reset indirect pointer
                sta          drbufph
                lda          gbuf+2                    ;get link to next directory block
                bne          nxtdir0                   ;(if there is one)
                cmp          gbuf+3                    ;are both zero, i.e. no link?
                beq          errdir                    ;if so, then not all entries were accounted for.
nxtdir0         equ          *                         ;acc has value for block # (low)
                ldx          gbuf+3
                jsr          rdblk                     ;go read the next linked directory in.
                bcc          lookfil1                  ;branch if no error.
                rts                                    ;return error (in accumulator).
*
*
errfnf          lda          nofree                    ;was any free entry found?
                bne          fnf0
                lda          gbuf+2                    ;test link
                bne          telfree
                cmp          gbuf+3                    ;if both are zero, then give up
                beq          fnf0                      ; simply report 'not found'
telfree         sta          d.entblk
                lda          gbuf+3
                sta          d.entblk+1                ;assume first entry of next block
                lda          #1                        ; is free for use.
                sta          d.entnum
                sta          nofree                    ; mark d.entnum as valid (for create)
fnf0            jsr          nxtpnam1                  ;test for 'file not found' versus 'path not found'
errpath1        sec                                    ;if non-zero then 'path not found'.
                beq          fnf1
                lda          #pathnotfnd               ;report no such path.
                rts
fnf1            lda          #fnferr                   ;report file not found.
                rts
                page
*
namfound        jsr          nxtpname                  ;adjust index to next name in path.
                beq          filfound                  ;branch if that was last name.
                ldy          #d.stor                   ;be sure this is a directory entry
                lda          (drbufpl),y               ;high nibble will tell
                and          #$f0
                cmp          #dirtyp*16                ;is it a sub-directory?
                bne          errpath1                  ;report the user's mistake
                ldy          #d.frst                   ;get address of first sub-directory block
                lda          (drbufpl),y
                sta          bloknml                   ;(no checking is done here for a valid
                iny                                    ; block number... )
                sta          d.head                    ;save as file's header block too.
                lda          (drbufpl),y
                sta          bloknmh
                sta          d.head+1
                jsr          rdgbuf                    ;read sub-directory into gbuf
                bcs          fnderr1                   ;return immediately any error encountered.
                lda          gbuf+hcent+4              ;get the number of files
                sta          entcntl                   ; contained in this directory
                lda          gbuf+hcent+5
                sta          entcnth
                lda          gbuf+hcmp+4               ;test backward compatability
                bne          errcomp                   ;if not, don't proceed
                lda          gbuf+hpenab+4             ;make sure password disabled
                ldx          #0
                sec
                rol          a
tstpas0         bcc          tstpas1
                inx
tstpas1         asl          a
                bne          tstpas0
                cpx          #5                        ;is password disabled?
                beq          movhead
*
errcomp         lda          #cpterr                   ;tell them this directory is not compatable
fnderr1         sec
                rts
*
movhead         jsr          movhed0                   ;move info about this directory
                jmp          lookfil0                  ;do next local pathname
*
movhed0         ldx          #$a                       ;move info about this directory
movhed1         lda          gbuf+hcrdt+4,x
                sta          h.credt,x
                dex
                bpl          movhed1
                lda          gbuf+4                    ;if this is root, then nothing to do.
                and          #$f0
                eor          #$f0                      ;test header type.
                beq          mvhed3                    ;branch if root.
                ldx          #3                        ;otherwise, save owner info about this header.
mvhed2          lda          gbuf+hrblk+4,x
                sta          own.blok,x
                dex
                bpl          mvhed2
mvhed3          rts
*
                page
*
*
filfound        equ          *
entadr          lda          h.maxent                  ;figure out which is entry number this is.
                sec
                sbc          cntent                    ;max entries - count entries + 1 = entry number
                adc          #0                        ;(carry is/was set)
                sta          d.entnum
                lda          bloknml
                sta          d.entblk
                lda          bloknmh                   ;and indicate block number of this directory.
                sta          d.entblk+1
                clc
                rts
*
looknam         lda          h.maxent                  ;reset count of files per block
                sta          cntent
                lda          #<gbuf
                sta          drbufph
                lda          #4
loknam1         sta          drbufpl                   ;reset indirect pointer to gbuf
                bcs          loknam2                   ;branch if this block contains a header
                ldy          #d.stor
                lda          (drbufpl),y               ;get length of name in directory
                bne          isname                    ;branch if there is a name.
                lda          nofree                    ;test to see if a free entry has been declared.
                bne          loknam2                   ;yes bump to next entry
                jsr          entadr                    ;set address for current entry
                inc          nofree                    ;indicate a free spot has been found
                bne          loknam2                   ;branch always.
*
isname          and          #$f                       ;strip type (this is checked by 'filfound')
                inc          totent                    ;(bump count of valid files found)
                sta          namcnt                    ;save name length as counter
                ldx          pnptr                     ;get index to current path.
                cmp          pathbuf,x                 ;are both names of the same length?
                bne          loknam2                   ;no, bump to next entry
*
cmpname         inx                                    ;(first) next letter index
                iny
                lda          (drbufpl),y               ;compare names letter by letter
                cmp          pathbuf,x
                bne          loknam2
                dec          namcnt                    ;have all letters been compared?
                bne          cmpname                   ;no, continue..
                clc                                    ;by golly, we got us a match!
noname          rts
*
loknam2         dec          cntent                    ;have we checked all possible entries in this block?
                sec
                beq          noname                    ;yes, give up.
                lda          h.entln                   ;add entry length to current pointer
                clc
                adc          drbufpl
                bcc          loknam1                   ;branch if we're still in the first page.
                inc          drbufph                   ;look on second page
                clc                                    ;carry should always be clear before looking at next.
                bcc          loknam1                   ;branch always...
                page

; ####################################################################################################
; #   END OF FILE:  FNDFIL
; #   LINES      :  211
; #   CHARACTERS :  11829
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  NEWFNDVOL
; ####################################################################################################

*
preproot        jsr          findvol                   ;search vcb's and devices for specified volume.
                bcs          novolume                  ;branch if not found.
                lda          #0                        ;zero out directory temps.
                ldy          #$42                      ;
clrdsp          sta          own.blok,y                ;and owner info.
                dey
                bpl          clrdsp
                lda          devnum                    ;set up device number for this directory.
                sta          d.dev
                jsr          movhed0                   ;set up other header info from directory in gbuf.
                ldy          #1                        ;and clean up misc.
                ldx          vcbptr
                inx
rootmisc        lda          vcb+vcbtblk,x             ;misc info includes
                sta          h.tblk,y                  ;total # of blocks,
                lda          vcb+vcbdmap,x             ; the address of the first bitmap
                sta          h.bmap,y
                lda          bloknml,y                 ;and directory's disk address,
                sta          d.head,y
                lda          h.fcnt,y                  ;and lastly, setting up a counter for the number of
                sta          entcntl,y                 ; files in this directory.
                dex                                    ;move low order bytes too.
                dey
                bpl          rootmisc
*
nxtpname        jsr          nxtpnam1                  ;get new pnptr in y and next namlen in acc.
                sty          pnptr                     ;save new pathname pointer.
                rts                                    ;(status reg according to accumulator)
*
nxtpnam1        ldy          pnptr                     ;bump pathname pointer to next name
                lda          pathbuf,y                 ; in the path...
                sec
                adc          pnptr                     ;if this addition results in zero,
                tay                                    ; then prefixed directory has been moved to
                bne          nxpnmret                  ; another device. branch if not.
                lda          devnum                    ;revise devnum for prefixed directory
                sta          p.dev
nxpnmret        lda          pathbuf,y                 ;test for end of name.
                clc                                    ;indicate no errors.
novolume        rts
*
*
findvol         lda          #0
                ldy          pfixptr                   ;use prefix volume name to look up vcb.
                bit          prfxflg                   ;is this a prefixed path?
                bpl          fndvol2                   ;branch in it is.
*
fndvol1         tay                                    ;set ptr to volume name.
fndvol2         sty          vnptr                     ;save pointer.
                sta          devnum                    ;zero out device number until vcb located.
fndvol3         pha                                    ;acc now used as vcb lookup index
                tax                                    ;move pointer to x for index.
                lda          vcb,x                     ;get vcb volume name length
                bne          matchvol                  ;branch if claimed vcb to be tested.
nxtvcb          ldy          vnptr                     ;restore ptr to reqested volume name.
                pla                                    ;now adjust vcb index to next vcb entry.
                clc
                adc          #$20
                bcc          fndvol3                   ;branch if more vcb's to check.
                bcs          lookvol                   ;otherwise go look for unlogged volumes.
*
matchvol        sta          namcnt                    ;save length of vol name to be compared
mtchvol1        cmp          pathbuf,y                 ;is it the same as requested vol name?
                bne          nxtvcb                    ;branch if not.
                inx
                iny                                    ;bump to next character
                lda          vcb,x
                dec          namcnt                    ;was that the last character?
                bpl          mtchvol1                  ;branch if not.
*
                pla                                    ;restore pointer to vcb that matches.
                tax
                sta          vcbptr                    ;save it for future reference.
                lda          vcb+vcbdev,x              ;get its device number
                sta          devnum                    ;save it.
                lda          #$00                      ; assume prefix is not used and
                sta          bloknmh                   ; that root directory is to be used.
                lda          #$02
                sta          bloknml
                lda          vnptr                     ;= 0 if no prefix.
pfxdir          tay                                    ;if prefix, then find ptr to prefixed dir name.
                sta          pnptr                     ;save path ptr.
                beq          fndvol4                   ;branch if no prefix.
                sec                                    ;bump to next dir in prefix path
                adc          pathbuf,y
                bcc          pfxdir                    ;branch if there is another dir in prefix.
                lda          p.blok                    ;volume verification will occur at
                sta          bloknml                   ; sub directory level.
                lda          p.blok+1
                sta          bloknmh
*
******verify volume name******
*
fndvol4         jsr          rdgbuf                    ;read in directory (or prefix directory)
                bcs          wrgvol                    ;if error then look on other devices
                jsr          cmppnam                   ;compare directory name with pathname
                bcc          wrg7                      ;if they match, don't look elswhere.
*
wrgvol          ldx          vcbptr                    ;find out if current (matched) vcb is active.
                lda          vcb+vcbstat,x             ; i.e. does it have open files?
                bmi          lvolerr                   ;report not found if active.
*
lookvol         lda          vnptr                     ;make path pointer same as volume ptr.
                sta          pnptr
                jsr          mvdevnums                 ;copy all device numbers to be examined.
                lda          devnum                    ;log current device first, before searching others
                bne          wrg3
wrg1            ldx          devcnt                    ;scan look list for devices we need
wrg2            lda          loklst,x                  ; to search for the requested volume.
                bne          wrg4                      ;branch if we've a device to look at.
                dex
                bpl          wrg2                      ;look at next guy.
lvolerr         lda          #vnferr                   ;report that no mounted volume
                sec                                    ; matches the requested.
wrg7            rts
*
wrg3            ldx          devcnt                    ;now remove the device from the list
wrg4            cmp          loklst,x                  ; of prospective devices (so we don't look twice)
                beq          wrg5                      ;branch if match.
                dex                                    ;look until found.
                bpl          wrg4                      ;branch always taken! (usually!) * * *
* -------------------- see rev note 16 -----------------------------
                bmi          lvolerr                   ;never unless device was manually removed from devlst (/ram)
* ------------------------------------------------------------------
*
wrg5            sta          devnum                    ;preserve dedice we're about to investigate.
                lda          #0
                sta          loklst,x                  ;mark this one as tested.
                jsr          fnddvcb                   ;find vcb that claims this device, if any.
                bcs          fnvolerr                  ;branch if vcb full.
                ldx          vcbptr                    ;did 'fnddvcb' find it or did it return free vcb?
                lda          vcb,x
                beq          wrg6                      ;branch if free vcb.
                lda          vcb+vcbstat,x             ;is this volume active?
                bmi          wrg1                      ;if so, no need to re-log.
wrg6            lda          #2                        ;go read root directory into gbuf.
                ldx          #0
                jsr          rdblk
                bcs          wrg1                      ;ignore if unable to read.
                jsr          logvcb                    ;go log in this volume's proper name.
                bcs          wrg1                      ;look at next if non xdos disk was mounted.
                jsr          cmppnam                   ;is this the volume we're looking for?
                bcs          wrg1                      ;branch if not.
fnvolerr        rts                                    ;return to caller.
*
mvdevnums       ldx          devcnt                    ;copy all device numbers to be examined.
mvdvnum1        lda          devlst,x
                and          #$f0                      ;strip device type info.
                sta          loklst,x                  ;copy them to a temporary workspace.
                dex
                bpl          mvdvnum1
                ldx          devcnt
                rts
*
fnddvcb         lda          #0                        ;look for vcb with this device number.
                ldy          #$ff
fddvcb          tax                                    ;new index to next vcb.
                lda          vcb+vcbdev,x              ;check all devnums.
                cmp          devnum                    ;is this the vcb were looking for?
                bne          fnxtvcb                   ;branch if not.
                stx          vcbptr
                clc                                    ;indicate found.
                rts
fnxtvcb         lda          vcb,x                     ;is this a free vcb?
                bne          fnxvcb1                   ;branch if not.
                iny
                stx          vcbptr
fnxvcb1         txa                                    ;now...
                clc                                    ;bump index to next vcb.
                adc          #$20
                bne          fddvcb
                tya                                    ;were any free vcb's available?
                bmi          vfulerr                   ;branch if not.
                clc                                    ;indicate no errors
vfulerr         lda          #vcbfull
                rts
*
cmppnam         ldx          #0                        ;index to directory name.
                ldy          pnptr                     ;index to pathname
                lda          gbuf+4                    ;get directory name length (and type)
                cmp          #$e0                      ;also make sure it's a directory
                bcc          vnocmp                    ;branch if not a directory.
                and          #$f                       ;isolate name length
                sta          namcnt                    ;save as counter.
                bne          cmpvnm1                   ;branch if valid length
vnocmp          sec                                    ;indicate not what were looking for.
                rts
cmpvnm0         lda          gbuf+4,x                  ;get next char.
cmpvnm1         cmp          pathbuf,y
                bne          vnocmp                    ;branch if not the same.
                inx                                    ;chek nxt char.
                iny
                dec          namcnt
                bpl          cmpvnm0                   ;branch if more to compare.
                clc                                    ;otherwise we got a match!!!
                rts
*
logvcb          ldx          vcbptr                    ;is this a previously logged in volume
                lda          vcb,x                     ;(acc=0?)
                beq          logvcb1                   ;no, go ahead and prepare vcb.
                jsr          cmpvcb                    ;does vcb match volume read?
                bcc          vcblogd                   ;yes, don't disturb it.
*
logvcb1         lda          #0                        ;zero out vcb entry
                ldy          #vcbsize-1
zervcb          sta          vcb,x
                inx
                dey
                bpl          zervcb
                jsr          tstsos                    ;make sure it's an xdos diskette.
                bcs          vcblogd                   ;if not, return carry set.
                jsr          tstdupvol                 ;find out if a duplicate with open files already exists
                bcs          notlog0
                lda          gbuf+4                    ;move volume name to vcb
                and          #$f                       ;strip root marker
                tay
                pha
                ora          vcbptr
                tax
movolnm         lda          gbuf+4,y
                sta          vcb,x
                dex
                dey
                bne          movolnm
                pla                                    ;get length again
                sta          vcb,x                     ;save that too.
                lda          devnum
                sta          vcb+vcbdev,x              ;save device number also.
                lda          gbuf+vtblk+4              ;and totol number of blocks on this unit,
                sta          vcb+vcbtblk,x
                lda          gbuf+vtblk+5
                sta          vcb+vcbtblk+1,x
                lda          bloknml                   ;and address of root directory
                sta          vcb+vcbroot,x
                lda          bloknmh
                sta          vcb+vcbroot+1,x
                lda          gbuf+vbmap+4              ;and lastly, the address
                sta          vcb+vcbdmap,x             ; of the first bitmap
                lda          gbuf+vbmap+5
                sta          vcb+vcbdmap+1,x
notlog0         clc                                    ;indicate that it was logged if posible.
vcblogd         rts
*
cmpvcb          lda          gbuf+4                    ;compare volume name in vcb
                and          #$f                       ; with name in directory
                cmp          vcb,x                     ;are they same length
* -------------------- see rev note 23 --------------------
                stx          xvcbptr
* -----------------------------------------------------------
                bne          notsam1
                tay
                ora          xvcbptr
                tax
vcbcmp1         lda          gbuf+4,y
                cmp          vcb,x
notsam1         sec                                    ;anticipate different names
                bne          notsame
                dex
                dey
                bne          vcbcmp1
                clc                                    ;indicate match.
notsame         equ          *
* -------------------- see rev note 23 --------------------
                ldx          xvcbptr                   ;get back offset to start of vcb
* -----------------------------------------------------------
                rts
*
tstdupvol       lda          #0                        ;look for other logged in volumes with same name.
tsdupv1         tax
                jsr          cmpvcb
                bcs          tsdupv2                   ;branch if no match.
                lda          vcb+vcbstat,x             ;test for any open files
                bmi          founddup                  ;tell the sucker he can't look at this volume!
                lda          #0                        ;take duplicate off line if no open files.
                sta          vcb,x
                sta          vcb+vcbdev,x
                beq          nodupvol                  ;return that all is ok to log in new.
*
tsdupv2         txa                                    ;index to next vcb
                clc
                and          #$e0                      ;strip odd stuff.
                adc          #vcbsize                  ;bump to next entry.
                bcc          tsdupv1                   ;branch if more to look at.
*
nodupvol        clc
                rts
*
founddup        sta          duplflag                  ;a duplicate has been detected.
                stx          vcbentry                  ;save pointer to conflicting vcb.
                sec                                    ;indicate error
                rts
                page
*
tsfrblk         ldx          vcbptr                    ;find out if enough free blocks
                lda          vcb+vcbtfre+1,x           ;available to accomdate the request.
                ora          vcb+vcbtfre,x             ;but first find out if we got a proper count for this volume.
                bne          cmpfreb                   ;branch if count is non-zero
tkfrecnt        jsr          cntbms                    ;get # of bitmaps.
                sta          bmcnt                     ;save it.
                lda          #0                        ;start count at zero.
                sta          scrtch
                sta          scrtch+1
                lda          #$ff                      ;mark 'first free' temp as unknown
                sta          nofree
                jsr          upbmap                    ;(nothing happens if it don't hafta.)
                bcs          tfberr                    ;branch if we got trouble,
                ldx          vcbptr                    ;get address of first bit map.
                lda          vcb+vcbdmap,x
                sta          bloknml
                lda          vcb+vcbdmap+1,x
                sta          bloknmh
bmaprd          jsr          rdgbuf                    ;use g(eneral)buff(er) for temporary
                bcs          tfberr                    ; space to count free blocks (bits)
                jsr          count                     ;go count em
                dec          bmcnt                     ;was that the last bit map?
                bmi          chgvcb                    ;if so, go change fcb to avoid doing this again!
                inc          bloknml                   ;note: the organization of the bit maps
                bne          bmaprd                    ; are contiguous for sos version 0
                inc          bloknmh                   ; if some other organization is implemented, this code
                jmp          bmaprd                    ; must be changed!
                page
*
chgvcb          ldx          vcbptr                    ;mark which block had first free space
                lda          nofree
                bmi          dskfull                   ;branch if no free space was found.
                sta          vcb+vcbcmap,x             ;update the free count.
                lda          scrtch+1                  ;get high count byte
                sta          vcb+vcbtfre+1,x           ;update volume control block.
                lda          scrtch
                sta          vcb+vcbtfre,x             ;and low byte too...
cmpfreb         lda          vcb+vcbtfre,x             ;compare total available
                sec
                sbc          reql                      ; free blocks on this volume.
                lda          vcb+vcbtfre+1,x
                sbc          reqh
                bcc          dskfull
                clc
                rts
dskfull         lda          #ovrerr
                sec
tfberr          rts
                page
*
count           ldy          #0                        ;begin at the beginning.
frcont          lda          gbuf,y                    ;get bit pattern
                beq          frcnt1                    ;don't bother counting nothin'
                jsr          cntfree
frcnt1          lda          gbuf+$100,y               ;do both pages with same loop
                beq          frcnt2
                jsr          cntfree
frcnt2          iny
                bne          frcont                    ;loop till all 512 bytes counted
                bit          nofree                    ;has first block with free space been found yet?
                bpl          frcnt3                    ;branch if it has.
                lda          scrtch                    ;test to see if any blocks were counted
                ora          scrtch+1
                beq          frcnt3                    ;branch if none counted.
                jsr          cntbms                    ;get total # of maps.
                sec                                    ;subtract countdown from total bit maps
                sbc          bmcnt
                sta          nofree
frcnt3          rts
*
cntfree         asl          a                         ;count the number of bits in this byte.
                bcc          cfree1
                inc          scrtch
                bne          cfree1
                inc          scrtch+1
cfree1          ora          #0
                bne          cntfree                   ;loop until all bits counted.
                rts
*
cntbms          ldx          vcbptr
                ldy          vcb+vcbtblk+1,x           ;return the # of bit maps
                lda          vcb+vcbtblk,x             ; posible with the total count
                bne          cntbms1                   ; found in the vcb...
                dey                                    ; adjust for bitmap block boundary
cntbms1         tya
                lsr          a                         ;divide by 16. the result is the number
                lsr          a                         ; of bit maps.
                lsr          a
                lsr          a
                rts
*

; ####################################################################################################
; #   END OF FILE:  NEWFNDVOL
; #   LINES      :  385
; #   CHARACTERS :  22320
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  ALLOC
; ####################################################################################################

                page
*
dealloc         stx          bmcnt                     ;save high order address of block to be freed.
                pha                                    ;save it
                ldx          vcbptr                    ; while the bitmap
                lda          vcb+vcbtblk+1,x           ; disk address is checked
                cmp          bmcnt                     ; to see if it makes sense
                pla                                    ; restore
                bcc          dealerr1                  ; branch if impossible
                tax
                and          #$7                       ;get the bit to be or-ed in.
                tay
                lda          whichbit,y                ;(shifting takes 7 bytes, but is slower)
                sta          nofree                    ;save bit pattern
                txa                                    ;get low block address again.
                lsr          bmcnt
                ror          a                         ;get pointer to byte in bitmap that represents
                lsr          bmcnt                     ; the block address.
                ror          a
                lsr          bmcnt
                ror          a
                sta          bmptr                     ;save pointer.
                lsr          bmcnt                     ;now transfer bit which specifies which page of bitmap.
                rol          half
                jsr          fndbmap                   ;make absolutely sure we've got the right device.
                bcs          dealerr                   ;return any errors.
                lda          bmacmap                   ; what is the current map
                cmp          bmcnt                     ;is in-core bit map the one we want?
                beq          deall1                    ;branch if in-core is correct.
                jsr          upbmap                    ;put current map away.
                bcs          dealerr                   ;pass back any error.
                lda          bmcnt                     ;get desired map number.
                ldx          vcbptr
                sta          vcb+vcbcmap,x             ;and make it current.
                lda          bmadev
                jsr          gtbmap                    ;read it into the buffer,
                bcs          dealerr
deall1          ldy          bmptr                     ;index to byte.
                lsr          half
                lda          nofree                    ;(get individual bit)
                bcc          deall2                    ;branch if on page one of bitmap.
                ora          bmbuf+$100,y
                sta          bmbuf+$100,y
                bcs          deall3                    ;branch always taken
deall2          equ          *
bmbufhi         ora          bmbuf,y
                sta          bmbuf,y
deall3          lda          #$80                      ;mark bitmap as modified.
                ora          bmastat
                sta          bmastat
                inc          deblock                   ;bump count of blocks deallocated
                bne          deall4
                inc          deblock+1
deall4          clc
dealerr         rts
dealerr1        lda          #bitmapadr                ; bit map block number impossible
                sec                                    ; say bit map disk address wrong
                rts                                    ;   (probably data masquerading as index block)
                page
*
alc1blk         jsr          fndbmap                   ;get address of bit map in 'bmadr'
                bcs          erralc1                   ;branch if error encountered
srchfre         ldy          #0                        ;start search at beginning of bit map block
                sty          half                      ;indicate which half (page) we're searching.
getbits1        lda          bmbuf,y
                bne          bitfound                  ;free blocks are indicated by 'on' bits
                iny
                bne          getbits1                  ;check all of 'em in first page.
*
                inc          half                      ;indicate search has progressed to page 2
                inc          basval                    ;base value= base address/2048
getbits2        lda          bmbuf+$100,y              ;search second half for free block
                bne          bitfound
                iny
                bne          getbits2
*
                inc          basval                    ; add 2048 offset for next page
                jsr          nxtbmap                   ;get next bitmap (if it exists) and update vcb.
                bcc          srchfre                   ;branch if no error encountered.
erralc1         rts                                    ;return error.
                page
*
bitfound        sty          bmptr                     ;save indx pointer to valid bit group
                lda          basval                    ;set up for block address calculation
                sta          scrtch+1
                tya                                    ;get address of bit pattern
                asl          a                         ;multiply this and basval by 8
                rol          scrtch+1
                asl          a
                rol          scrtch+1
                asl          a
                rol          scrtch+1
                tax                                    ;now x= low address within 7 of actual address.
                sec
                lda          half
                beq          page1alc                  ;branch if allocating from 1st half
                lda          bmbuf+$100,y              ;get pattern from second page
                bcs          adcalc                    ;branch always
page1alc        lda          bmbuf,y                   ;get bit pattern from first page
adcalc          rol          a                         ;find left most 'on' bit
                bcs          bounce                    ;branch if found.
                inx                                    ;adjust low address
                bne          adcalc                    ;branch always
bounce          lsr          a                         ;restore all but left most bit to original position
                bcc          bounce                    ;loop until mark (set above) moves into carry
                stx          scrtch                    ;save low address.
                ldx          half                      ;which half of bit map?
                bne          page2alc
                sta          bmbuf,y
                beq          drtybmap                  ;branch always
*
page2alc        sta          bmbuf+$100,y              ;update bitmap to show allocated block in use.
drtybmap        lda          #$80                      ;indicate map has been modified
                ora          bmastat
                sta          bmastat                   ; by setting dirty bit.
                ldy          vcbptr                    ;subtract 1 from total free
                lda          vcb+vcbtfre,y             ; blocks in vcb to account for newly
                sbc          #1                        ; allocated block (carry is set from 'bounce')
                sta          vcb+vcbtfre,y
                bcs          ret1blk                   ; branch if hi free count doesn't need adjustment.
*
                lda          vcb+vcbtfre+1,y           ;adjust high count.
                sbc          #0                        ;(carry is clear, so acc=acc-1)
                sta          vcb+vcbtfre+1,y
ret1blk         clc                                    ;indicate no error encountered
                lda          scrtch                    ;get address low in acc.
                ldy          scrtch+1                  ;and high address in y
                rts                                    ;return address of newly allocated block.
*
                page
nxtbmap         ldy          vcbptr                    ;before bumping to next map,
                lda          vcb+vcbtblk+1,y           ;check to be sure there is
                lsr          a                         ; indeed a next map!
                lsr          a
                lsr          a
                lsr          a
                cmp          vcb+vcbcmap,y             ;are there more maps?
                beq          nomorbit                  ;branch if no more to look at.
                lda          vcb+vcbcmap,y             ;add 1 to current map
                clc
                adc          #1
                sta          vcb+vcbcmap,y
                jsr          upbmap
*
fndbmap         ldy          vcbptr                    ;get device number
                lda          vcb+vcbdev,y
                cmp          bmadev
                beq          freshmap
                jsr          upbmap                    ;save out other volumes bitmap, and
                bcs          nogo
                ldy          vcbptr
                lda          vcb+vcbdev,y
                sta          bmadev                    ; read in fresh bitmap for this device.
freshmap        equ          *
                ldy          bmastat                   ;is this one already modified?
                bmi          bmfound                   ;yes, return pointer in 'bmadr'
                jsr          gtbmap                    ;otherwise read in fresh bit map
                bcs          nogo                      ;branch if unsuccessful.
*
bmfound         equ          *
                ldy          vcbptr
                lda          vcb+vcbcmap,y
                asl          a
                sta          basval
                clc                                    ;indicate all is valid and good!
nogo            rts
*
nomorbit        lda          #ovrerr                   ;indicate request can't be filled.
                sec                                    ;indicate error
                rts
*
upbmap          clc                                    ;anticipate nothing to do
                lda          bmastat                   ;is current map dirty?
                bpl          nogo                      ;no need to do anything
                jsr          wrtbmap                   ;it is dirty, update device!
                bcs          nogo                      ; error encountered on writing
                lda          #0
                sta          bmastat                   ;mark bm buffer as free
                rts                                    ;all done!
*
*
gtbmap          sta          bmadev                    ;read bitmap specified by dev & vcb
                ldy          vcbptr                    ;get lowest map number with free blocks in it.
                lda          vcb+vcbcmap,y
                sta          bmacmap                   ; associate the offset with the bitmap control block
                clc                                    ;add this number to the base
                adc          vcb+vcbdmap,y             ; address of first bit map
                sta          bmadadr                   ;save low address of bit map to be used.
                lda          vcb+vcbdmap+1,y           ;now get high disk address of map
                adc          #0                        ;add to this the state of the carry
                sta          bmadadr+1                 ;save high disk address too.
*
                lda          #rdcmd                    ;(x contains an index to determine which buffer)
dobmap          sta          dhpcmd                    ;save device command
                lda          devnum                    ; preserve current devnum.
                pha
                lda          bmadev                    ;get bitmap's device number.
                sta          devnum
                lda          bmadadr                   ;and map's disk address
                sta          bloknml
                lda          bmadadr+1
                sta          bloknmh
                lda          bmbufhi+2                 ;lastly get the address of the buffer
                jsr          dobitmap                  ;(note: low address is fixed to zero as this is a buffer)
                tax                                    ;preserve error code, if any.
                pla                                    ; restore
                sta          devnum                    ; the devnum we came in with!
                bcc          dobmap1                   ;return devnum if no error.
                txa                                    ;return any errors.
dobmap1         rts
*
rdblk           equ          *
                sta          bloknml
                stx          bloknmh
                jsr          rdgbuf
                rts
*
wrtbmap         lda          #wrtcmd                   ;write bit map.
                bne          dobmap                    ;branch always
*
wrtgbuf         lda          #wrtcmd                   ;set call for write.
                bne          svgcmd                    ;branch always.
rdgbuf          lda          #rdcmd                    ;set call for read.
svgcmd          sta          dhpcmd                    ;passed to device handler.
                lda          #<gbuf                    ;get high address of general buffer
dobitmap        php                                    ;no interupts allowed
                sei
                sta          dbufph
                lda          #0                        ;general purpose buffers always
                sta          dbufpl                    ; start on a page boundary.
                sta          serr                      ; clear global error value
                lda          #$ff                      ;also,
                sta          ioaccess                  ; set to indicate reg call made to dev handler.
                lda          devnum                    ;transfer the device number for dispatcher to convert to unit number.
                sta          unitnum
                jsr          dmgr                      ; call the driver
                bcs          fioerr1                   ;branch if error
                plp                                    ;restore interupts.
                clc
                rts
fioerr1         plp                                    ;restore interupts
                sec
                rts
*

; ####################################################################################################
; #   END OF FILE:  ALLOC
; #   LINES      :  244
; #   CHARACTERS :  14399
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  POSN.OPEN
; ####################################################################################################

                page
getmark         ldx          fcbptr                    ;get index to open file control block.
                ldy          #c.mark                   ;and index to user's mark parameter.
gmark1          lda          fcb+fcbmark,x             ;transfer current position
                sta          (par),y                   ; to user's parameter list.
                inx
                iny
                cpy          #c.mark+3                 ;have all three bytes been transferred.
                bne          gmark1                    ;branch if not...
                clc                                    ;no errors.
                rts
*
*
errmeof         lda          #posnerr                  ;report invalid position.
                sec
                rts
*
*
setmark         ldy          #c.mark+2                 ;get index to user's desired position
                ldx          fcbptr                    ;and file's control block index
                inx                                    ;(bump by 2 for index to hi eof)
                inx
                sec                                    ;indicate comparisons are necessary
smark1          lda          (par),y                   ;move it to 'tpos'
                sta          tposll-c.mark,y
                bcc          smark2                    ;branch if we already know mark<eof.
                cmp          fcb+fcbeof,x              ;carry or z flag must be clear to qualify.
                bcc          smark2                    ;branch if mark qualifies for sure.
                bne          errmeof                   ;branch if mark>eof
                dex
*
smark2          dey                                    ;prepare to move/compare next lower byte of mark.
                tya                                    ;test for all bytes moved/tested.
                eor          #c.mark-1                 ;to preserve carry status.
                bne          smark1                    ;branch if more.
*
*
rdposn          equ          *
                ldy          fcbptr                    ;first test to see if new position is
                lda          fcb+fcbmark+1,y           ; within the same (current) data block.
                and          #$fe
                sta          scrtch
                lda          tposlh                    ;get middle byte of new position
                sec
                sbc          scrtch
                sta          scrtch
                bcc          typmark                   ;branch if possibly l.t. current position
                cmp          #2                        ;must be within 512 bytes of beginning of current
                bcs          typmark
                lda          tposhi                    ;now make sure were talkin about
                cmp          fcb+fcbmark+2,y           ; the same 64k chunk!
                bne          typmark                   ;branch if we aren't.
                jmp          svmark                    ;if we is, adjust fcb, posptr and return.
*
typmark         equ          *                         ;now find out which type
                lda          fcb+fcbstyp,y             ; of file we're positioning on.
                beq          ferrtyp                   ;there is no such type as zero, branch never!
                cmp          #4                        ;is it a tree class file?
                bcc          trepos                    ;yes, go position
                jmp          dirmark                   ; no, test for directory type.
*
*
ferrtyp         ldy          #fcbptr                   ;clear illegally typed fcb entry
                sta          fcb+fcbrefn,y
                lda          #badrefnum                ;tell em there is no such file
                sec
                rts
*
                page
trepos          equ          *                         ;use storage type as number of index levels
                lda          fcb+fcbstyp,y             ; (since 1=seed, 2=sapling, and 3=tree)
                sta          levels
                lda          fcb+fcbstat,y             ;must not forget previous data.
                and          #datmod                   ;therefore, see if previous data was modified
                beq          posnew1                   ; then disk must be updated.
                jsr          wfcbdat                   ;go write current data block.
                bcs          poserr                    ;return any error encountered.
*
posnew1         ldy          fcbptr                    ;test to see if current
                lda          fcb+fcbmark+2,y           ; index block is going to be usable...
                and          #$fe                      ; or in other words-
                sta          scrtch                    ; is new position within 128k of the beginning
                lda          tposhi                    ; of current sapling level chunk.
                sec
                sbc          scrtch
                bcc          posnew2                   ;branch if a new index block is also needed
                cmp          #2                        ;new position is > than begining of old. is it within 128k?
                bcs          posnew2                   ;branch if not.
                ldx          levels                    ;is the file we're dealing with a seed?
                dex
                bne          datlevel                  ;no, use current indexes.
tstiny          lda          tposlh                    ;is new position under 512?
                lsr          a
                ora          tposhi
                bne          noidxdat                  ;no, mark both data and index block as un-allocated.
                lda          fcb+fcbfrst,y             ;first block is only block and it's data!
                sta          bloknml
                lda          fcb+fcbfrst+1,y           ;(high block address)
                jmp          rnewpos                   ;go read in block and set appropriate statuses.
*
                page
posnew2         equ          *                         ;gota check to see if previous
                lda          fcb+fcbstat,y             ; index block was modified.
                and          #idxmod
                beq          posnidx                   ;read in over it if current is up to date.
                jsr          wfcbidx                   ;go update index on disk (block addr in fcb)
                bcs          poserr
posnidx         ldx          levels                    ;before reading in top index, check to be sure
                cpx          #3                        ; that there is a top index...
                beq          posindex                  ;branch if file is full blown tree.
                lda          tposhi                    ;is new position within range of a
                lsr          a                         ; sapling file (l.t. 128k)?
                php                                    ;anticipate no good.
                lda          #topalc+idxalc+datalc     ;(to indicate no level is allocated for new position.)
                plp                                    ;z flag tells all...
                bne          nodata                    ;go mark 'em all dummy.
                jsr          clrstats                  ;go clear status bits 0,1,2 (index/data alloc status).
                dex                                    ;(unaffected since loaded above) check for seed
                beq          tstiny                    ;if seed, check for position l.t. 512...
                jsr          rfcbfst                   ;go get only index block
                bcs          poserr                    ;branch if error
                ldy          fcbptr                    ;save newly loaded index block's address
                lda          bloknml
                sta          fcb+fcbidxb,y
                lda          bloknmh
                sta          fcb+fcbidxb+1,y
                bcc          datlevel                  ;branch always...
*
poserr          equ          *                         ;carry always set when branched to
                rts
*
posindex        jsr          clrstats                  ;clear all allocation requirements for previous position
                jsr          rfcbfst                   ;get highest level index block.
                bcs          poserr
                lda          tposhi                    ;then test for a sap level index block
                lsr          a
                tay
                lda          (tindx),y
                inc          tindx+1
                cmp          (tindx),y                 ;(both hi and lo will be zero if no index exists)
                bne          saplevel
                cmp          #0                        ;are both bytes zero?
                bne          saplevel
                dec          tindx+1                   ;don't leave wrong pointers laying around!
noidxdat        lda          #idxalc+datalc            ;show neither index or data block allocated.
                jmp          nodata
*
                page
saplevel        sta          bloknml                   ;read in next lower index block
                lda          (tindx),y                 ;(hi address)
                sta          bloknmh
                dec          tindx+1
                jsr          rfcbidx                   ;read in sapling level
                bcs          poserr
datlevel        lda          tposhi                    ;now get block address of data block
                lsr          a
                lda          tposlh                    ;( if there is one )
                ror          a
                tay
                lda          (tindx),y                 ;data block address low
                inc          tindx+1
                cmp          (tindx),y
                bne          posnew3
                cmp          #0
                bne          posnew3
                lda          #datalc                   ;show data block as never been allocated
                dec          tindx+1
*
nodata          ldy          fcbptr                    ;set status to show whats missin'
                ora          fcb+fcbstat,y
                sta          fcb+fcbstat,y
                lsr          a                         ;throw away bit that says data block un-allocated
                lsr          a                         ; cuz we know that. carry now indicates if index block
                jsr          zipdata                   ; also is invalid and needs to be zeroed (carry undisturbed)
                bcc          svmark                    ;branch if index block doesn't need zippin.
*
***************** see rev note #40 ***************************
*
                jsr          zeroindex                 ; go zero index block in user's i/o buffer
                jmp          svmark
*
zeroindex       lda          #0
                tay
zipidx          sta          (tindx),y                 ; zero out the index half of the user's
                iny                                    ; i/o buffer.
                bne          zipidx
                inc          tindx+1
zpidx1          sta          (tindx),y
                iny
                bne          zpidx1
                dec          tindx+1                   ;restore proper address
                rts                                    ; that's all.
**************************************************************
*
zipdata         lda          #0                        ; also is invalid and needs to be zeroed.
                tay
zipdat0         sta          (datptr),y                ;zero out data area
                iny
                bne          zipdat0
                inc          datptr+1
zpdat1          sta          (datptr),y
                iny
                bne          zpdat1
                dec          datptr+1
                rts
*
                page
*
posnew3         sta          bloknml                   ;get data block of new position
                lda          (tindx),y                 ;(hi address)
                dec          tindx+1
rnewpos         sta          bloknmh
                jsr          rfcbdat
                bcs          pritz                     ;return any error
                jsr          clrstats                  ;show whole chain is allocated
svmark          ldy          fcbptr                    ;update position in file control block
                iny
                iny
                ldx          #2
svmrk1          lda          fcb+fcbmark,y             ; remember oldmark in case
                sta          oldmark,x                 ; calling routine fails later
                lda          tposll,x
                sta          fcb+fcbmark,y
                dey
                dex                                    ;move 3 byte position marker
                bpl          svmrk1
*
                clc                                    ;last, but not least, set up
                lda          datptr                    ; indirect address to buffer page pointed
                sta          posptr                    ; to by the current position marker.
                lda          tposlh
                and          #1
                adc          datptr+1
                sta          posptr+1
pritz           rts                                    ;carry set indicates error!
*
*
clrstats        ldy          fcbptr                    ;clear allocation states for data block
                lda          fcb+fcbstat,y             ; and both levels of indexes.
                and          #$ff-topalc-idxalc-datalc
                sta          fcb+fcbstat,y             ;this says that either they exist currently
                rts                                    ; or that they're unnecessary for current position.
*
                page
*
dirmark         cmp          #dirtyp                   ;is it a directory?
                beq          dirpos                    ;yes...
                lda          #cpterr                   ;no, there is a compatablity problem-
                jsr          syserr                    ;the damn thing should of never been opened!
*
dirpos          lda          scrtch                    ;recover results of previous subtraction.
                lsr          a                         ;use difference as counter as to how many
                sta          cntent                    ; blocks must be read to get to new position.
                lda          fcb+fcbmark+1,y           ;test for position direction.
                cmp          tposlh                    ;carry indicates direction...
                bcc          dirfwrd                   ; if set, position forward.
dirvrse         ldy          #0                        ;otherwise, read directory file in reverse order.
                jsr          dirpos1                   ;read previous block.
                bcs          drposerr                  ;branch if anything goes wrong.
                inc          cntent                    ;count up to 128
                bpl          dirvrse                   ;loop if there is more blocks to pass over.
                bmi          svmark                    ;branch always.
*
dirfwrd         ldy          #2                        ;position is forward from current position.
                jsr          dirpos1                   ;read next directory block.
                bcs          drposerr
                dec          cntent
                bne          dirfwrd                   ;loop if position not found in this block.
                beq          svmark                    ;branch always.
*
dirpos1         lda          (datptr),y                ;get link address of previous or
                sta          bloknml                   ; next directory block.
                iny                                    ;but first be sure there is a link.
                cmp          (datptr),y
                bne          dirpos2                   ;branch if certain link exists
                cmp          #0                        ;are bothe link bytes 0?
                bne          dirpos2                   ;nope, just happen to be the same value.
                lda          #eoferr                   ;something is wrong with this directory file!
drposerr        sec                                    ;indicate error
                rts
*
dirpos2         lda          (datptr),y                ;(high order block address)
                sta          bloknmh
*
* drop into rfcbdat (read file's data block)
*
                page
*
* note: for directory positioning, no optimization has been done since
*   since directory files will almost always be less than 6 blocks.
*   if more speed is required or directory type files are to be used
*   for other purposes requiring more blocks, then the recommended
*   method is to call rfcbdat for the first block and go directly to
*   device (via jmp (iounitl)) handler for subsequent accesses.
* also note that no checking is done for read/write enable since a
*   directory file can only be opened for read access.
*
rfcbdat         lda          #rdcmd                    ;set read command.
                sta          dhpcmd
                ldx          #datptr                   ;use x to point at address of data buffer
                jsr          fileio1                   ;go do file input.
                bcs          rdaterr                   ;return any error
                ldy          fcbptr
                lda          bloknml
                sta          fcb+fcbdatb,y             ;save block number just read in fcb.
                lda          bloknmh
                sta          fcb+fcbdatb+1,y
rdaterr         rts                                    ;carry set indicates error
*
rfcbidx         lda          #rdcmd                    ;prepare to read in index block.
                sta          dhpcmd
                ldx          #tindx                    ;point at address of current index buffer
                jsr          fileio1                   ;go read index block.
                bcs          rdfcberr                  ; report error
                ldy          fcbptr
                lda          bloknml
                sta          fcb+fcbidxb,y             ;save block address of this index in fcb.
                lda          bloknmh
                sta          fcb+fcbidxb+1,y
                clc
rdfcberr        rts
*
wfcbfst1        lda          #wrtcmd                   ;set write mode for device
                dfb          $2c                       ;skip next 2 bytes for pseudo-branch always to rwfst
*
rfcbfst         lda          #rdcmd                    ;set read mode for device
rwfst           pha                                    ;save command
                lda          #fcbfrst
                ora          fcbptr                    ;add offset to fcbptr
                tay
                pla
                ldx          #tindx                    ;read block into index portion of file buffer
*
* drop into dofileio
*
dofileio        sta          dhpcmd                    ;save command.
                lda          fcb,y                     ;get disk block address from fcb.
                sta          bloknml                   ;block zero not legal.
                cmp          fcb+1,y
                bne          fileio
                cmp          #0                        ;are both bytes zero?
                bne          fileio                    ;no, continue with request.
                lda          #alcerr                   ;otherwise report allocation error.
                jsr          sysdeath                  ;never returns...
*
                page
fileio          lda          fcb+1,y                   ;get high address of disk block
                sta          bloknmh
fileio1         php                                    ;no interupts from here on out.
                sei
                lda          0,x                       ;get memory address of buffer from
                sta          dbufpl                    ; zero page pointed to by
                lda          1,x                       ; the x-register.
                sta          dbufph                    ; and pass address to device handler
                ldy          fcbptr
                lda          fcb+fcbdevn,y             ;of course having the device number
                sta          devnum                    ; would make the whole operation more meaningful...
                lda          #$ff                      ;also,
                sta          ioaccess                  ; set to indicate reg call made to dev handler.
                lda          devnum                    ;transfer the device number for dispatcher to convert to unit number.
                sta          unitnum
                lda          #0
                sta          serr                      ; clear global error value
                jsr          dmgr                      ; call the driver
                bcs          fioerr                    ;branch if error
                plp                                    ;restore interupts.
                clc
                rts
fioerr          plp                                    ;restore interupts
                sec
                rts
*
wfcbfst         equ          *                         ; first update the bitmap
                jsr          upbmap
                jmp          wfcbfst1                  ;and go write file's first block!
*
*
wfcbdat         ldx          #datptr
                lda          #fcbdatb                  ;point at memory address with x and disk address with y.
                ora          fcbptr                    ;add offset to fcbptr
                tay                                    ;and put it in y.
                lda          #wrtcmd                   ;write data block.
                jsr          dofileio
                bcs          filioerr                  ; report any errors
                lda          #$ff-datmod               ;mark data status as current.
                jmp          fcbupdat
*
wfcbidx         equ          *
                jsr          upbmap                    ; go update bitmap
                ldx          #tindx                    ; point at address of index buffer
                lda          #fcbidxb                  ; and block address of that index block.
                ora          fcbptr
                tay
                lda          #wrtcmd
                jsr          dofileio                  ;go write out index block.
                bcs          filioerr                  ; report any errors
                lda          #$ff-idxmod               ;mark index status as current.
fcbupdat        ldy          fcbptr                    ;change status byte to
                and          fcb+fcbstat,y             ; reflect successful disk file update.
                sta          fcb+fcbstat,y             ;(carry is unaffected)
filioerr        rts
*
*
                page
open            jsr          findfile                  ;first of all look up the file...
                bcc          open0
                cmp          #badpath                  ;is an attempt to open a root directory?
                bne          erropn                    ;no, pass back error
*
open0           jsr          tstopen                   ;find out if any other files are writing
                bcc          open1                     ; to this same file. (branch if not)
errbusy         lda          #filbusy                  ;report shared access not allowed.
erropn          sec
                rts                                    ;return error.
*
*****************  see rev note #47  ***************
*errcmpat lda #cpterr ;report file is incompatable!
wrgstype        lda          #typerr                   ; report file is of wrong storage type!
****************************************************
                sec
                rts
*
open1           ldy          fcbptr                    ;get address of first free fcb found
                lda          fcbflg                    ;this byte indicates that an free fcb found if non zero.
                bne          asgnfcb                   ; is available for use.
                lda          #fcbfull                  ;report fcb full error.
                sec
                rts
*
asgnfcb         ldx          #$1f                      ;assign fcb, but first
                lda          #0                        ; clean out any old rubbish left around...
clrfcb          sta          fcb,y
                iny
                dex
                bpl          clrfcb
                lda          #fcbentn                  ;now begin claim by moving in file info
                tax                                    ; use x as source index
                ora          fcbptr                    ; and y as destination (fcb)
                tay
fcbownr         lda          d.dev-1,x                 ; move ownership information.
                sta          fcb,y                     ;note: this code depends upon the defined
                dey                                    ; order of both the fcb and directory entry
                dex
                bne          fcbownr                   ; buffer (d.). beware of changes!!! *************
                lda          dfil+d.stor               ;get storage type.
                lsr          a                         ;strip off file name length.
                lsr          a
                lsr          a                         ;(by dividing by 16)
                lsr          a
                tax                                    ;save in x for later type comparison
                sta          fcb+fcbstyp,y             ; and in fcb for future access.
                lda          dfil+d.attr               ;get files attributes and
                and          #readen+writen            ; use it as a default access request.
                cpx          #dirtyp                   ;if directory, don't allow write enable
                bne          svattr1
                and          #readen
svattr1         sta          fcb+fcbattr,y
                and          #writen                   ;check for write enabled requested.
                beq          open3                     ;branch if read only open.
                lda          totent                    ;otherwise, be sure no one else is reading same
                bne          errbusy                   ; file (set up by tstopen).
*
open3           cpx          #tretyp+1                 ;is it a tree type file?
                bcc          open4                     ;test for further compatablity. it must
                cpx          #dirtyp                   ; be either a tree or a directory.
******************  see rev note #47  ************
* bne errcmpat ;report incompatable.
                bne          wrgstype                  ; report file is of wrong storage type.
**************************************************
open4           ldx          #6                        ;move address of first block of file,
open5           sta          bloknmh                   ; end of file, and current usage count.
                lda          fcbptr
                ora          ofcbtbl,x                 ;this is done via a translation
                tay                                    ; table between directory info and fcb.
                lda          dfil+d.frst,x
                sta          fcb,y
                dex                                    ;has all info been moved?
                bpl          open5
                sta          bloknml                   ;last loop stored hi addr of frst block.
                ldy          fcbptr
                lda          cntent                    ;this was set up by 'tstopen'.............
                sta          fcb+fcbrefn,y             ;claim fcb for this file.
*
                jsr          alcbuffr                  ;go allocate buffer in memtables.
                bcs          erropen2                  ;give up if any errors occurr.
                jsr          fndfcbuf                  ;returns address of bufs in data & index pointers.
                lda          level                     ;mark level at which
                sta          fcb+fcblevl,y             ; file was opened
                lda          fcb+fcbstyp,y             ;file must be positioned to beginning.
                cmp          #tretyp+1                 ;is it a tree file?
                bcs          opndir                    ;no, assume it's a directory.
                lda          #$ff                      ;fool the position routine into giving
                sta          fcb+fcbmark+2,y           ; a valid position with preloaded data, etc.
                ldy          #2                        ;set desired position to zero.
                lda          #0
opnpos1         sta          tposll,y
                dey
                bpl          opnpos1
                jsr          rdposn                    ;let tree position routine do the rest.
                bcc          opendone                  ;branch if successful.
*
                page
erropen2        pha                                    ;save error code.
                ldy          fcbptr                    ;return buffer to free space
                lda          fcb+fcbfbuf,y
                beq          erropen3                  ;branch if no bufnum.
                jsr          relbuffr                  ;doesn't matter if it was never allocated.
                ldy          fcbptr                    ;since error was encountered before file
erropen3        lda          #0                        ; was successfully opened, then
                sta          fcb+fcbrefn,y             ; its necessary to release fcb.
                pla
                sec
                rts
*
opndir          jsr          rfcbdat                   ;read in first block of directory file.
                bcs          erropen2                  ;return any error after freeing buffer & fcb
opendone        ldx          vcbptr                    ;index to volume control block
                inc          vcb+vcbopnc,x             ;add 1 to the number of files currently open.
                lda          vcb+vcbstat,x             ;and indicate that this volume has
                ora          #$80                      ; at least 1 file active.
                sta          vcb+vcbstat,x
                ldy          fcbptr                    ;index to file control block
                lda          fcb+fcbrefn,y             ;return reference number to user.
                ldy          #c.outref
                sta          (par),y
                clc                                    ;indicate successful open!
                rts                                    ;all done...
                page
tstopen         lda          #0
                sta          cntent                    ;this temp returns the refnum of a free fcb.
                sta          totent                    ;this is used as a flag to indicate file is already open.
                sta          fcbflg                    ;this is a flag to indicate a free fcb is available.
*
tstopn1         tay                                    ;index to next fcb
                ldx          fcbflg                    ;test for free fcb found.
                bne          tstopn2                   ;branch if already found.
                inc          cntent
tstopn2         lda          fcb+fcbrefn,y             ;is this fcb in use?
                bne          chkactv                   ;branch if it is.
                txa                                    ;if not, should we claim it?
                bne          tsnxfcb                   ;branch if free fcb already found.
                sty          fcbptr                    ;save index to free fcb.
                lda          #$ff                      ;set fcb flag to indicate free fcb found.
                sta          fcbflg
                bne          tsnxfcb                   ;branch always to test next fcb.
*
chkactv         tya                                    ;add offset to index to ownership info.
                ora          #fcbentn
                tay                                    ;put it back in y.
                ldx          #fcbentn                  ;index to directory entry owner info.
whowns          lda          fcb,y
                cmp          d.dev-1,x                 ;all bytes must match to say that its
                bne          tsnxfcb                   ; the same file again.
                dey                                    ;index to next lower bytes.
                dex
                bne          whowns                    ;loop to check all owner info.
                inc          totent                    ;file is already open,
                lda          fcb+fcbattr,y             ;now see if its already opened for write
                and          #writen                   ; if so, report file busy (with carry set).
                beq          tsnxfcb                   ;branch if this file is read access only.
                sec
                rts
*
tsnxfcb         tya                                    ;calc position of next fcb.
                and          #$e0                      ;first strip any posible index offsets.
                clc
                adc          #$20                      ;bump to next fcb.
                bne          tstopn1                   ;branch if more to compare.
                clc                                    ;report no conflicts.
                rts
*

; ####################################################################################################
; #   END OF FILE:  POSN.OPEN
; #   LINES      :  571
; #   CHARACTERS :  33547
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  READ.WRITE
; ####################################################################################################

                page
read            jsr          mvdbufr                   ;first transfer  buffer adr & request count
                jsr          mvcbytes                  ; to a more accessable location, also get fcbattr, clc.
                pha                                    ;save attributes for now.
                jsr          calcmrk                   ;calc mark after read, test mark>eof
                pla                                    ;carry set indicates end mark>eof
                and          #readen                   ;test for read enabled first.
                bne          read1                     ;branch if ok to read
                lda          #accserr                  ;report illegal access.
                bne          gofix1                    ;branch always taken.
                skp          1
read1           bcc          read2                     ;branch if result mark<eof.
;adjust request to read up to (but not including) end of file.
                ldy          fcbptr
                lda          fcb+fcbeof,y              ;result= (eof-1)-position
                sbc          tposll
                sta          cbytes
                sta          rwreql
                lda          fcb+fcbeof+1,y
                sbc          tposlh
                sta          cbytes+1
                sta          rwreqh
                ora          cbytes                    ;if both bytes are zero, report eof error.
                bne          read3
                lda          #eoferr
gofix1          jmp          errfix1
                skp          1
read2           lda          cbytes
                ora          cbytes+1
                bne          read3                     ;branch if read request definitely non-zero.
gorddne         jmp          rwdone                    ;do nothing.
                skp          1
read3           jsr          valdbuf                   ;validate user's data buffer range.
                bcs          gofix1                    ;branch if memory conflict.
                jsr          gfcbstyp                  ;get storage type.
                cmp          #tretyp+1                 ;now find if it's a tree or other.
                bcc          tread                     ;branch if a tree file.
                jmp          dread                     ;othewise assume it's a directory.
                skp          1
tread           jsr          rdposn                    ;get data pointer set up.
                bcs          gofix1                    ;report any errors
                jsr          preprw                    ;test for newline, sets up for partial read.
                jsr          readpart                  ;move current data buffer contents to user area
                bvs          gorddne                   ;branch if request is satisfied.
                bcs          tread                     ;carry set indicates newline is set.
                lda          rwreqh                    ;find out how many blocks are to be read
                lsr          a                         ;if less than two, then do it the slow way.
                beq          tread
                sta          bulkcnt                   ;save bulk block count.
                jsr          gfcbstat                  ;make sure current data area doesn't need writing before
                and          #datmod                   ; resetting pointer to read directly into
                bne          tread                     ; user's area. branch if data need to be written
                sta          ioaccess                  ; to force first call thru all device handler checking.
                lda          usrbuf                    ;make the data buffer the user's space.
                sta          datptr
                lda          usrbuf+1
                sta          datptr+1
                page
rdfast          jsr          rdposn                    ;get next block directly into user space.
                bcs          errfix                    ;branch on any error.
rdfast0         inc          datptr+1                  ;bump all pointers by 512 (one block)
                inc          datptr+1
                dec          rwreqh
                dec          rwreqh
                inc          tposlh
                inc          tposlh
                bne          rdfast1                   ;branch if position does not get to a 64k boundary.
                inc          tposhi                    ;otherwise, must chect for a 128k boundary
                lda          tposhi                    ; set carry if mod 128k has been reached
                eor          #1
                lsr          a
rdfast1         dec          bulkcnt                   ;have we read all we can fast?
                bne          rdfast2                   ;branch if more to read.
                jsr          fxdatptr                  ;go fix up data pointer to xdos buffer.
                lda          rwreql                    ;test for end of read.
                ora          rwreqh                    ;are both zero?
                beq          rwdone
                bne          tread                     ;no, read last partial block.
*
rdfast2         bcs          rdfast
                lda          tposhi                    ;get index to next block address
                lsr          a
                lda          tposlh
                ror          a
                tay                                    ;index to address is int(pos/512)
                lda          (tindx),y                 ;get low address
                sta          bloknml
                inc          tindx+1
                cmp          (tindx),y                 ;are both hi and low address the same?
                bne          realrd                    ;no, it's a real block address.
                cmp          #0                        ;are both bytes zero?
                bne          realrd                    ; nope -- must be real data
                sta          ioaccess                  ; don't do repeatio just after sparse
                beq          nostuf                    ; branch always (carry set)
realrd          lda          (tindx),y                 ;get high address byte
                clc
nostuf          dec          tindx+1
                bcs          rdfast                    ;branch if no block to read
                sta          bloknmh
                lda          ioaccess                  ;has first call gone to device yet?
                beq          rdfast                    ;nope, go thru normal route...
                clc
                php                                    ;interupts cannot occur while calling dmgr
                sei
                lda          datptr+1                  ;reset hi buffer address for device handler
                sta          dbufph
                jsr          dmgr
                bcs          errfx00                   ;branch if error
                plp
                bcc          rdfast0                   ;no errors, branch always.
                page
errfx00         plp                                    ;restore interupts.
errfix          pha                                    ;save error code
                jsr          fxdatptr                  ;go restore data pointers, etc...
                pla
errfix1         pha                                    ;save error code
                jsr          rwdone                    ;pass back number of bytes actually read.
                pla
                sec                                    ;report error
                rts
*
                skp          1
rwdone          ldy          #c.trnscnt                ;return total number of bytes actually read
                sec                                    ; this is derived from cbytes-rwreq
                lda          cbytes
                sbc          rwreql
                sta          (par),y
                iny
                lda          cbytes+1
                sbc          rwreqh
                sta          (par),y
                jmp          rdposn                    ;leave with valid position in fcb.
*
preprw          ldy          fcbptr                    ;adjust pointer to user's buffer to
                sec                                    ;make the transfer
                lda          usrbuf
                sbc          tposll
                sta          usrbuf
                bcs          preprw1                   ;branch if no adjustment to hi addr. needed.
                dec          usrbuf+1
preprw1         lda          fcb+fcbnlmsk,y            ;test for new line enabled.
                clc
                beq          nonewlin                  ;branch if newline is not enabled
                sec                                    ;carry set indicates newline enabled.
                sta          nlmask
                lda          fcb+fcbnewl,y             ;move newline character to more
                sta          nlchar                    ; accessable spot.
nonewlin        ldy          tposll                    ;get index to first data
                lda          datptr                    ;reset low order of posptr to beginning of page.
                sta          posptr
                ldx          rwreql                    ;and lastly get low order count of requested bytes.
                rts                                    ;return statuses...
*
readpart        txa                                    ;(x contains low count of bytes to move)
                bne          rdpart0                   ;branch if request is not a even pages
                lda          rwreqh                    ;a call of zero bytes should never get here!
                beq          setrdne                   ;branch if nothin' to do.
                dec          rwreqh
rdpart0         dex
rdpart          lda          (posptr),y                ;move data to user's buffer
                sta          (usrbuf),y                ; one byte at a time.
*
*************** see rev note #48 *************
*
* the following 4 commented out lines are the original code...
* txa ;note: this routine is coded to be
* beq endrqchk ; fastest when newline is disabled.
*rdpart1 bcs tstnewl ;branch if new line needs to be tested.
*rdpart2 dex
                bcs          tstnewl                   ; let's test for newline first!
rdpart2         txa                                    ; note: x must be unchanged from tstnewl!
                beq          endrqchk                  ; see if read request is satisfied...
rdpart1         equ          *                         ; continue
***********************************************
                dex                                    ; dec # of bytes left to move.
                iny                                    ;page crossed?
                bne          rdpart                    ;no. move next byte.
                lda          posptr+1                  ;test for end of buffer
                inc          usrbuf+1                  ; but first adjust user buffer pointer
                inc          tposlh                    ; and position.
                bne          rdpart3
                inc          tposhi
rdpart3         inc          posptr+1                  ;and sos buffer high address.
                eor          datptr+1                  ;(carry has been cleverly undisturbed.)
                beq          rdpart                    ;branch if more to read in buffer.
                clv                                    ;indicate not finished.
                bvc          rdprtdne                  ;branch always.
*
endrqchk        lda          rwreqh
                beq          rdrqdne                   ;branch if reqest satisfied.
                iny                                    ;done with this block of data?
                bne          endrchk1                  ;no, adjust high byte of request.
                lda          posptr+1                  ;maybe- check for end of block buffer.
                eor          datptr+1                  ;(don't disturb carry)
                bne          endrchk2                  ;branch if hi count can be dealt with next time.
endrchk1        dec          rwreqh
endrchk2        dey                                    ;restore proper value to 'y'
                jmp          rdpart1
*
tstnewl         lda          (posptr),y                ;get last byte transfered again.
                and          nlmask                    ;only bits on in mask are significant.
                eor          nlchar                    ;have we matched newline character?
                bne          rdpart2                   ;no, read next.
rdrqdne         iny                                    ;adjust position.
                bne          setrdne
                inc          usrbuf+1                  ;bump pointers.
                inc          tposlh
                bne          setrdne
                inc          tposhi
setrdne         bit          setvflg                   ;(set v flag)
rdprtdne        sty          tposll                    ;save low position
                bvs          rdone1
                inx                                    ;leave request as +1 for next call
rdone1          stx          rwreql                    ;and remainder of request count.
                php                                    ;save statuses
                clc                                    ;adjust user's low buffer address
                tya
                adc          usrbuf
                sta          usrbuf
                bcc          rdpart4
                inc          usrbuf+1                  ;adjust hi address as needed.
rdpart4         plp                                    ;restore return statuses
setvflg         rts                                    ;(this byte <$60> is used to set v flag)
*
fxdatptr        lda          datptr                    ;put current user buffer
                sta          usrbuf                    ; address back to normal
                lda          datptr+1
                sta          usrbuf+1                  ;bank pair byte should be moved also.
                ldy          fcbptr                    ;restore buffer address
                jmp          fndfcbuf
*
                page
*
* read directory file...
*
dread           jsr          rdposn
                bcs          errdrd                    ;pass back any errors
                jsr          preprw                    ;prepare for transfer.
                jsr          readpart                  ;move data to user's buffer
                bvc          dread                     ;repeat until request is satisfied.
                jsr          rwdone                    ;update fcb as to new position.
                bcc          dredone                   ;branch if all is well.
                cmp          #eoferr                   ;was last read to end of file?
                sec                                    ;anticipate some other problem
                bne          drederr                   ;branch if not eof error.
                jsr          svmark
                jsr          zipdata                   ;clear out data block.
                ldy          #0                        ;provide dummy back pointer for future re-position
                ldx          fcbptr                    ;get hi byte of last block.
dred1           lda          fcb+fcbdatb,x
                sta          (datptr),y
                lda          #0                        ;mark current block as imposible.
                sta          fcb+fcbdatb,x
                inx
                iny                                    ;bump indexes to do both hi & low bytes.
                cpy          #2
                bne          dred1
dredone         clc                                    ;indicate no error
drederr         rts
*
errdrd          jmp          errfix1                   ;report how much we could transfer before error.
*
mvcbytes        ldy          #c.reqcnt                 ;move request count
                lda          (par),y                   ;to a more accessable location.
                sta          cbytes
                sta          rwreql
                iny
                lda          (par),y
                sta          cbytes+1
                sta          rwreqh
                ldy          fcbptr                    ;also return y=val(fcbptr),
                lda          fcb+fcbattr,y             ; and a=attributes
                clc                                    ;and carry clear...
                rts
*
mvdbufr         ldy          #c.datbuf                 ;move pointer to users buffer to bfm
                lda          (par),y
                sta          usrbuf                    ; z-page area.
                iny
                lda          (par),y
                sta          usrbuf+1
gfcbstyp        ldy          fcbptr                    ;also return storage type.
                lda          fcb+fcbstyp,y
                rts
*
calcmrk         ldx          #0                        ;this subroutine adds the requested byte
                ldy          fcbptr
                clc
calcmrk1        lda          fcb+fcbmark,y             ; count to mark, and returns sum
                sta          tposll,x                  ; in scrtch and also returns mark in tpos.
                sta          oldmark,x                 ; and oldmark.
                adc          cbytes,x
                sta          scrtch,x                  ;on exit: y, x, a=unknown
                txa                                    ; carry set indicates scrtch>eof.
                eor          #2                        ;(cbytes+2 always = 0)
                beq          eoftest
                iny
                inx
                bne          calcmrk1                  ;branch always
eoftest         lda          scrtch,x                  ; new mark in scrtch!
                cmp          fcb+fcbeof,y              ;is new position > eof?
                bcc          eoftst1                   ;no, proceed.
                bne          eoftst1                   ;yes, adjust 'cbytes' request
                dey
                dex                                    ;have we compared all tree bytes?
                bpl          eoftest                   ;no, test next lowest.
eoftst1         rts
                skp          2
werreof         jsr          plus2fcb                  ;reset eof to pre-error position.
weof1           lda          oldeof,x                  ;place oldeof back into fcb.
                sta          fcb+fcbeof,y
                lda          oldmark,x                 ;also reset mark to last best write position.
                sta          fcb+fcbmark,y
                sta          scrtch,x                  ;and copy mark to scrtch for test of
                dey                                    ; eof less than mark.
                dex
                bpl          weof1
                jsr          plus2fcb                  ;get pointers to test eof<mark
                jsr          eoftest                   ;carry set means mark>eof!!
* drop into wadjeof to adjust eof to mark if necessary.
                skp          1
wadjeof         jsr          plus2fcb                  ;get y=fcbptr+2, x=2, a=y
wadj1           lda          fcb+fcbeof,y              ;copy eof to oldeof
                sta          oldeof,x
                bcc          wadj2                     ;and if carry set...
                lda          scrtch,x                  ;copy scrtch to fcb's eof
                sta          fcb+fcbeof,y
wadj2           dey
                dex                                    ;copy all three bytes.
                bpl          wadj1
                rts
                skp          1
plus2fcb        lda          #2                        ;on exit a&y=(fcbptr)+2
                tax                                    ;x=2
                ora          fcbptr
                tay
                rts
                page
write           equ          *                         ;first determine if reqested
                jsr          mvcbytes                  ; write is legal
                pha
                jsr          calcmrk                   ;save a copy of eof to oldeof, set/clr carry
                jsr          wadjeof                   ; to determine if new mark > eof.
                pla                                    ;get attributes again.
*
                and          #writen                   ;is write enabled?
                bne          write1                    ;yes, continue...
erraccs         lda          #accserr                  ;report illegal access.
                bne          writerror                 ;branch always taken.
*
write1          jsr          tstwprot                  ;otherwise, make sure device is not write protected.
                bcs          writerror                 ;report write potected and abort operation.
                lda          cbytes
                ora          cbytes+1                  ;anything to write?
                bne          write2                    ;branch if write request definitely non-zero.
                jmp          rwdone                    ;do nothing.
*
                page
write2          jsr          mvdbufr                   ;move pointer to users buffer to bfm
                cmp          #tretyp+1                 ;zpage area, also get storage type.
                bcs          erraccs                   ;if not tree, return an access error!
twrite          jsr          rdposn                    ;read block we're
                bcs          writerror
                jsr          gfcbstat
*
                and          #datalc+idxalc+topalc
                beq          trewrt1
                ldy          #0                        ;find out if enough disk space is available for
twrtalc         iny                                    ; indexes and data block
                lsr          a
                bne          twrtalc
                sty          reql
                sta          reqh
                jsr          tsfrblk
                bcs          writerror                 ;pass back any errors.
                jsr          gfcbstat                  ;now get more specific.
                and          #topalc                   ;are we lacking a tree top?
                beq          tstsapwr                  ;no, test for lack of sapling level index.
                jsr          topdown                   ;go allocate tree top and adjust file type.
                bcc          dblokalc                  ;continue with allocation of data block.
writerror       pha                                    ; save error
                jsr          werreof                   ;adjust eof and mark to pre-error state
                pla                                    ;restore error code.
                jmp          errfix1                   ; error return
                page
tstsapwr        jsr          gfcbstat                  ;get status byte again.
                and          #idxalc                   ;do we need a sapling level index block?
                beq          dblokalc                  ;no, assume it's just a data block needed.
                jsr          sapdown                   ;go allocate an index block and update tree top.
                bcs          writerror                 ;return any errors.
dblokalc        jsr          alcwblk                   ;go allocate for data block.
                bcs          writerror
                jsr          gfcbstat                  ;clear allocation required bits in status.
                ora          #idxmod                   ;but first tell 'em index block is dirty
                and          #$ff-datalc-idxalc-topalc
                sta          fcb+fcbstat,y
                lda          tposhi                    ;calculate position within index block.
                lsr          a
                lda          tposlh
                ror          a
                tay                                    ;now put block address into index block
                inc          tindx+1                   ; high byte first.
                lda          scrtch+1
                tax
                sta          (tindx),y
                dec          tindx+1                   ;(restore pointer to lower page of index block)
                lda          scrtch                    ;get low block address
                sta          (tindx),y                 ;now store low address.
                ldy          fcbptr                    ;also update file control block to indicate
                sta          fcb+fcbdatb,y             ; that this block is allocated.
                txa                                    ;get high address again.
                sta          fcb+fcbdatb+1,y
trewrt1         jsr          preprw                    ; write on
                jsr          wrtpart
                bvc          twrite
                jmp          rwdone                    ;update fcb with new position.
*
                page
wrtpart         txa
                bne          wrpart                    ;branch if request is not a even pages
                lda          rwreqh                    ;a call of zero bytes should never get here!
                beq          setwrdne                  ;do nothing!
*
                dec          rwreqh
wrpart          dex
                lda          (usrbuf),y                ;move data from user's buffer
                sta          (posptr),y                ; one byte at a time.
                txa
                beq          endwqchk
wrpart2         iny                                    ;page crossed?
                bne          wrpart                    ;no. move next byte.
                lda          posptr+1                  ;test for end of buffer
                inc          usrbuf+1                  ; but first adjust user buffer pointer
                inc          tposlh                    ; and position.
                bne          wrpart3
                inc          tposhi
; don't wrap around on file!
                bne          wrpart3
                lda          #posnerr                  ; say out of range if >32 meg
                bne          writerror
wrpart3         inc          posptr+1                  ;and sos buffer high address.
                eor          datptr+1                  ;(carry has been cleverly undisturbed.)
                beq          wrpart                    ;branch if more to write to buffer.
                clv                                    ;indicate not finished.
                bvc          wrprtdne                  ;branch always.
*
endwqchk        lda          rwreqh
                beq          wrtrqdne                  ;branch if reqest satisfied.
                iny                                    ;are we done with this block of data?
                bne          endwchk1                  ;branch if not.
                lda          posptr+1
                eor          datptr+1                  ;while this is redundant, it's necessary for
                bne          endwchk2                  ; proper adjustment of request count.
endwchk1        dec          rwreqh                    ;(not finished- ok to adjust hi byte.)
endwchk2        dey                                    ;reset modified y
                jmp          wrpart2
*
wrtrqdne        iny                                    ; and position.
                bne          setwrdne
                inc          usrbuf+1                  ;bump pointers.
                inc          tposlh
                bne          setwrdne
                inc          tposhi
setwrdne        bit          setvflg                   ;(set v flag)
wrprtdne        sty          tposll                    ;save low position
                stx          rwreql                    ;and remainder of request count.
                php                                    ;save statuses
                jsr          gfcbstat
                ora          #datmod+usemod
                sta          fcb+fcbstat,y
                clc                                    ;adjust user's low buffer address
                lda          tposll
                adc          usrbuf
                sta          usrbuf
                bcc          wrpart4
                inc          usrbuf+1                  ;adjust hi address as needed.
wrpart4         jsr          fcbused                   ; set directory flush bit
                plp                                    ;restore return statuses
                rts
                page
topdown         jsr          swapdown                  ;first make current 1st block an entry in new top.
                bcs          tpdwnerr                  ;return any errors
                jsr          gfcbstyp                  ;find out if storage type has been changed to 'tree'.
;(if not, assume it was originally a seed and
                cmp          #tretyp                   ; both levels need to be built.
                beq          topdwn1                   ; otherwise, only an index need be allocated)
                jsr          swapdown                  ;make previous swap a sap level index block.
                bcs          tpdwnerr
topdwn1         jsr          alcwblk                   ;get another block address for the sap level index.
                bcs          tpdwnerr
                lda          tposhi                    ;calculate position of new index block
                lsr          a                         ; in the top of the tree.
                tay
                lda          scrtch                    ;get address of newly alocated index block again
                tax
                sta          (tindx),y
                inc          tindx+1
                lda          scrtch+1
                sta          (tindx),y                 ;save hi address
                dec          tindx+1
                ldy          fcbptr                    ;make newly allocated block the current index block.
                sta          fcb+fcbidxb+1,y
                txa
*
                sta          fcb+fcbidxb,y
                jsr          wfcbfst                   ;save new top of tree.
                bcs          tpdwnerr
*
***************** see rev note #40 **************************
*
                jmp          zeroindex                 ; zero index block in user's i/o buffer.
* ldy #0 ;end by re-clearing current (new) index block.
* tya
*zindx1 sta (tindx),y ;do first page.
* iny
* bne zindx1
* inc tindx+1 ;bump addr to do second page.
*zindx2 sta (tindx),y
* iny
* bne zindx2
* dec tindx+1 ;restore original addr.
* rts
************************************************************
*
sapdown         jsr          gfcbstyp                  ;find out if we're dealing with a tree
                cmp          #seedtyp                  ;if seed then an adjustment to file type is necessary.
                beq          sapdwn1                   ;branch if seed.
                jsr          rfcbfst                   ;otherwise read in top of tree.
                bcc          topdwn1                   ;branch if no error.
tpdwnerr        rts                                    ;return errors
*
                page
sapdwn1         equ          *                         ;make current seed into a sapling
*
swapdown        jsr          alcwblk                   ;allocate a block before swap
                bcs          swaperr                   ;return errors immediately.
                ldy          fcbptr                    ;get previous first block
                lda          fcb+fcbfrst,y             ; address into index block.
                pha                                    ;save temporarly while swapping in new top index
                lda          scrtch                    ;get new block address (low)
                tax
                sta          fcb+fcbfrst,y
                lda          fcb+fcbfrst+1,y
                pha
                lda          scrtch+1                  ;and high address too.
                sta          fcb+fcbfrst+1,y
                sta          fcb+fcbidxb+1,y           ;make new top also the current index in memory.
                txa                                    ;get low address again
                sta          fcb+fcbidxb,y
                ldy          #0                        ;make previous the first entry in sub index
                inc          tindx+1
                pla
                sta          (tindx),y
                dec          tindx+1
                pla
                sta          (tindx),y
                jsr          wfcbfst                   ;save new file top.
                bcs          swaperr
                jsr          gfcbstyp                  ;now adjust storage type
                adc          #1                        ; by adding 1 (thus seed becomes sapling becomes tree)
                sta          fcb+fcbstyp,y
                lda          fcb+fcbstat,y             ;mark storage type modified.
                ora          #stpmod
                sta          fcb+fcbstat,y
                clc                                    ;return 'no error' status.
swaperr         rts
*
                page
alcwblk         jsr          alc1blk
                bcs          aluserr
                jsr          gfcbstat                  ;mark usage as modified
                ora          #usemod
                sta          fcb+fcbstat,y
                lda          fcb+fcbuse,y              ;bump current usage count by 1.
                clc
                adc          #1
                sta          fcb+fcbuse,y
                lda          fcb+fcbuse+1,y
                adc          #0
                sta          fcb+fcbuse+1,y
wrok            clc                                    ;indicate no error
aluserr         rts                                    ;all done
*
tstwprot        jsr          gfcbstat                  ;check for a 'never been modified' condition
                and          #usemod+datmod+idxmod+eofmod
                bne          wrok                      ;ordinary rts if known write ok.
                lda          fcb+fcbdevn,y             ;get file's device number.
                sta          devnum                    ;get current status of block device
twrprot1        sta          unitnum                   ; make the device status call.
                lda          bloknmh
                pha
                lda          bloknml                   ;save the current block values
                pha
                lda          #statcmd
                sta          dhpcmd
                sta          bloknml                   ;zero the block #
                sta          bloknmh
                php
                sei
                jsr          dmgr
                bcs          twerr                     ; branch if write protect error
                lda          #$00                      ; otherwise, assume no errors
twerr           plp                                    ; restore interrupt status
                clc
                tax                                    ; save error
                beq          twno                      ; branch if no error
                sec                                    ; else, set carry to show error
twno            equ          *
                pla
                sta          bloknml                   ;restore the block #
                pla
                sta          bloknmh
                txa
wprotret        rts                                    ; carry is indeterminate
*

; ####################################################################################################
; #   END OF FILE:  READ.WRITE
; #   LINES      :  615
; #   CHARACTERS :  35513
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  CLOSE.EOF
; ####################################################################################################

                page
close           ldy          #c.refnum                 ;close all?
                lda          (par),y
                bne          close1                    ;no, just one of 'em
                sta          cferr                     ; clear global close error
                lda          #0                        ;begin at the beginning.
clsall1         sta          fcbptr                    ;save current low byte of pointer
                tay                                    ; fetch the level at which
                lda          fcb+fcblevl,y             ; file was opened
                cmp          level                     ; test against current global level
                bcc          nxtclos                   ; dont close if files level is < global level
                lda          fcb+fcbrefn,y             ;is this reference file open?
                beq          nxtclos                   ;no, try next.
                jsr          flush2                    ;clean it out...
                bcs          closerr                   ; return flush errors
                jsr          close2                    ;update fcb & vcb
                ldy          #c.refnum
                lda          (par),y
                beq          nxtclos                   ; no err if close all
                bcs          closerr
nxtclos         lda          fcbptr                    ;bump pointer to next file control block.
                clc
                adc          #$20
                bcc          clsall1                   ;branch if within same page.
                lda          cferr                     ; on final close of close all report logged errors
                beq          closend                   ; branch if errors
                rts                                    ;carry already set (see bcc)
*
close1          jsr          flush1                    ;flush file first (including updating bit map)
                bcs          closerr                   ;report errors immediately!!
close2          ldy          fcbptr
                lda          fcb+fcbfbuf,y             ;release file buffer
                jsr          relbuffr
                bcs          closerr
                lda          #0
                ldy          fcbptr
                sta          fcb+fcbrefn,y             ;free file control block too.,
                lda          fcb+fcbdevn,y
                sta          devnum                    ;go look for associated vcb.
                jsr          fnddvcb
                ldx          vcbptr                    ;get vcbptr
                dec          vcb+vcbopnc,x             ;indicate one less file open.
                bne          closend                   ;branch if that wasn't the last...
                lda          vcb+vcbstat,x
                and          #$7f                      ;strip 'files open' bit
                sta          vcb+vcbstat,x
closend         clc
                rts
closerr         bcs          flsherr                   ; don't report closall err now
                page
flush           ldy          #c.refnum                 ;flush all?
                lda          (par),y
                bne          flush1                    ;no, just one of 'em
                sta          cferr                     ; clear global flush error
                lda          #0                        ;begin at the beginning.
flshal1         sta          fcbptr                    ;save current low byte of pointer
                tay                                    ;index to reference number
                lda          fcb+fcbrefn,y             ;is this reference file open?
                beq          nxflush                   ;no, try next.
                jsr          flush2                    ;clean it out...
                bcs          flsherr                   ;return any errors
*
nxflush         lda          fcbptr                    ;bump pointer to next file control block.
                clc
                adc          #$20
                bcc          flshal1                   ;branch if within same page.
flushend        clc
                lda          cferr                     ; on last flush of a flush(0)
                beq          f3                        ; branch if no logged errors
                sec                                    ; report error now
f3              rts
*
flush2          jsr          fndfcbuf                  ;must set up associated vcb an buffer locations first.
                bcc          flush2a                   ;branch if no error encountered.
flsherr         jmp          glberr                    ; check for close or flush all
*
flush1          lda          #0                        ; clear
                sta          cferr                     ; global error for normal refnum flush
                jsr          findfcb                   ;set up pointer to fcb user references
                bcs          flsherr                   ;return any errors
flush2a         equ          *                         ;test to see if file is
                lda          fcb+fcbattr,y             ;modified. first test write enabled.
                and          #writen
                beq          flushend                  ;branch if 'read only'
                lda          fcb+fcbdirty,y            ; see if eof has been modified
                bmi          flush2b                   ; branch if it has
                jsr          gfcbstat                  ;now test for data modified.
                and          #usemod+eofmod+datmod     ; was written to while it's been open?
                beq          flushend                  ;branch if file not modified.
flush2b         jsr          gfcbstat                  ;now test for data modified.
                and          #datmod                   ;does current data buffer need to be
                beq          flush3                    ; written? branch if not.
                jsr          wfcbdat                   ;if so, go write it stupid!
                bcs          flsherr
flush3          jsr          gfcbstat                  ;check to see if the index block (tree files only)
                and          #idxmod                   ; needs to be written.
                beq          flush4                    ;branch if not...
                jsr          wfcbidx
                bcs          flsherr                   ;return any errors.
                page
*
flush4          lda          #fcbentn                  ;now prepare to update directory
                tax
                ora          fcbptr
                tay
ownrmov         lda          fcb,y                     ;note: this code depends on the
                sta          d.dev-1,x                 ; defined order of the file control
                dey                                    ; block and the temporary directory area in 'workspc'! *************
                dex
                bne          ownrmov
                sta          devnum
                lda          d.head                    ;read the directory header for this file
                ldx          d.head+1
                jsr          rdblk                     ;read it into the general purpose buffer
                bcs          flsherr                   ;branch if error.
                jsr          movhed0                   ;move header info.
                lda          d.entblk                  ;get address of directory block that
                ldy          d.entblk+1                ; contains the file entry.
                cmp          d.head                    ;test to see if it's the same block that
                bne          flsheblk                  ; the header is in. branch if not.
                cpy          d.head+1
                beq          flush5                    ;branch if header block = entry block.
flsheblk        sta          bloknml
                sty          bloknmh
                jsr          rdgbuf                    ;get block with file entry in general buffer.
flush5          jsr          entcalc                   ;set up pointer to entry
                jsr          moventry                  ;move entry to temp entry buffer in 'workspc'
                ldy          fcbptr                    ;update 'blocks used' count.
                lda          fcb+fcbuse,y
                sta          dfil+d.usage
                lda          fcb+fcbuse+1,y
                sta          dfil+d.usage+1            ;hi byte too...
                ldx          #0                        ;and move in end of file mark whether
eofupdte        lda          fcb+fcbeof,y              ; we need to or not.
                sta          dfil+d.eof,x
                inx                                    ;move all three bytes.
                cpx          #3
                beq          eofup1
                lda          fcb+fcbfrst,y             ;also move in the address of
                sta          dfil+d.frst-1,x           ; the file's first block since
                iny                                    ; it might have changed since the file
                bne          eofupdte                  ; first opened. branch always taken.
*
                page
eofup1          lda          fcb+fcbstyp-2,y           ;the last thing to update is storage type (y=fcbptr+2).
                asl          a                         ;(shift it into the hi nibble)
                asl          a
                asl          a
                asl          a
                sta          scrtch
                lda          dfil+d.stor               ;get old type byte (it might be the same)
                and          #$f                       ;strip off old type
                ora          scrtch                    ;add in the new type,
                sta          dfil+d.stor               ;and put it away.
                jsr          drevise                   ;go update directory!
                bcs          flusherr
                ldy          fcbptr                    ; mark
                lda          fcb+fcbdirty,y            ; fcb/directory
                and          #$ff-fcbmod               ; as
                sta          fcb+fcbdirty,y            ; undirty
                lda          d.dev                     ; see if bitmap should be written.
                cmp          bmadev                    ;is it in same as current file?
                bne          flshend1                  ;yes, put it on the disk if necessary.
                jsr          upbmap                    ;go put it away.
                bcs          flusherr
flshend1        clc
                rts
flusherr        equ          *                         ; drop into glberr
*
glberr          equ          *                         ; report error immediately
* only if not a close all or flush all
                ldy          #c.refnum
                pha
                lda          (par),y
                bne          glberr1                   ; not an 'all' so report now
                clc
                pla
                sta          cferr                     ; save for later
                rts
glberr1         pla
                rts
*
gfcbstat        ldy          fcbptr                    ;index to fcb.
                lda          fcb+fcbstat,y             ;return status byte.
                rts                                    ;that is all...
*
seterr          lda          #accserr
                sec
eofretn         rts
                page
seteof          jsr          gfcbstyp                  ;only know how to move eof of tree, sapling, or seed.
                cmp          #tretyp+1
                bcs          seterr                    ;branch if other than tree
                asl          a
                asl          a
                asl          a
                asl          a
                sta          stortype                  ;may be used later for trimming the tree...
                lda          fcb+fcbattr,y             ;now check to insure write is enabled.
                and          #writen                   ;can we set new eof?
                beq          seterr                    ;nope, access error.
                jsr          tstwprot                  ;find out if mod is posible (hardware write protect)
                bcs          seterr
                ldy          fcbptr                    ; save old eof
                iny
                iny
                ldx          #2                        ; so it can be seen
setsave         lda          fcb+fcbeof,y              ; whether blocks need
                sta          oldeof,x                  ; to be released
                dey                                    ; upon
                dex                                    ; contraction
                bpl          setsave                   ; all three bytes of the eof
                ldy          #c.eof+2
                ldx          #2
neofpos         lda          (par),y                   ;position mark to new eof
                sta          tposll,x
                dey
                dex
                bpl          neofpos
                ldx          #2                        ; point to third byte
purtest         lda          oldeof,x                  ; see if eof moved backwards
                cmp          tposll,x                  ; so blocks can
                bcc          eofset                    ; be released (branch if not)
                bne          purge                     ; branch if blocks to be released
                dex
                bpl          purtest                   ; all three bytes
eofset          ldy          #c.eof+2
                ldx          fcbptr                    ;place new end of file into fcb.
                inx
                inx
eofset1         lda          (par),y
                sta          fcb+fcbeof,x
                dex
                dey
                cpy          #c.eof                    ;all three bytes moved?
                bcs          eofset1                   ;branch if not...
                jmp          fcbused                   ;mark fcb as dirty... all done.
*
purge           jsr          flush1                    ;make sure file is current.
                bcs          eofretn
                ldx          datptr+1                  ;restore pointer to index block
                inx
                inx                                    ;(zero page conflict with dirptr)
                stx          tindx+1
                ldx          datptr
                stx          tindx
                ldy          fcbptr                    ;find out if eof < mark.
                iny
                iny
                ldx          #2
neoftst         lda          fcb+fcbmark,y
                cmp          tposll,x                  ;compare until not equal or carry clear
                bcc          seteof1                   ;branch if eof>mark
                bne          seteof0                   ;branch if eof<mark
                dey
                dex
                bpl          neoftst                   ;loop on all three bytes
seteof0         ldy          fcbptr
                ldx          #0
fakeof          lda          tposll,x                  ;fake position, correct position
                sta          fcb+fcbmark,y
                iny                                    ; will be made below...
                inx                                    ;move all three bytes
                cpx          #3
                bne          fakeof
*
*
seteof1         jsr          tkfrecnt                  ; force proper free block count before releasing blocks
                lda          tposll                    ;now prepare for purge of excess blocks..
                sta          dseed                     ;all blocks and bytes beyond new eof
                lda          tposlh                    ; must be zeroed!
                sta          dsap
                and          #1
                sta          dseed+1
                lda          tposhi
                lsr          a
                sta          dtree
                ror          dsap                      ;pass position in terms of block & bytes
                lda          dseed                     ;now adjust for boundarys of $200
                ora          dseed+1
                bne          seteof3                   ;branch if no adjustment necessary
                lda          dsap                      ;get correct block positions for sap and
                sec                                    ; tree levels.
                sbc          #1
                sta          dsap                      ;deallocate for last (phantom) block.
                lda          #2                        ;and don't modify last data block.
                bcs          seteof2                   ;branch if tree level un affected.
                dec          dtree                     ;but if it is affected, make sure neweof#0
                bpl          seteof2                   ;branch if new eof not zero
                lda          #0                        ;otherwise, just make a nul seed out of it.
                sta          dtree
                sta          dsap
seteof2         sta          dseed+1
seteof3         ldy          fcbptr                    ;also must pass file's first block addr.
                lda          fcb+fcbfrst,y
                sta          firstbl
                lda          fcb+fcbfrst+1,y
                sta          firstbh
                lda          #0                        ;lastly, number of blocks to be
                sta          deblock                   ; freed should be initialized.
                sta          deblock+1
                jsr          detree                    ;go defoliate...
                php                                    ;save any error status until
                pha                                    ;fcb is cleaned up!
                sec
                ldy          fcbptr
                ldx          #0
adjfcb          lda          firstbl,x
                sta          fcb+fcbfrst,y             ;move in posible new first file block addr.
                lda          fcb+fcbuse,y              ;adjust usage count also
                sbc          deblock,x
                sta          fcb+fcbuse,y
                iny
                inx
                txa
                and          #1                        ;test for both bytes adjusted
                bne          adjfcb                    ; without disturbing carry.
                lda          stortype                  ;get posibly modified storage type
                lsr          a
                lsr          a
                lsr          a
                lsr          a
                ldy          fcbptr                    ;save it in fcb
                sta          fcb+fcbstyp,y
                jsr          clrstats                  ;make it look as though position has
                jsr          dvcbrev                   ; nothing allocated, update total blocks in vcb.
                ldy          fcbptr                    ;now correct position stuff.
                iny
                iny
                ldx          #2
corctpos        lda          fcb+fcbmark,y             ;tell rdposn to go to correct
                sta          tposll,x
                eor          #$80                      ; position from incorrect place.
                sta          fcb+fcbmark,y
                dey
                dex
                bpl          corctpos
                jsr          rdposn                    ;go do it!!!
                bcc          purge1                    ;branch if no error.
                tax                                    ;otherwise report latest error.
                pla
                plp
                txa                                    ;restore latest error code to stack
                sec
                php
                pha                                    ;save new error.
purge1          equ          *                         ;mark file as in need of a flush and
                jsr          eofset                    ;update fcb with new end of file
                jsr          flush1                    ;now go do flush
                bcc          purge2                    ;branch if no error.
                tax                                    ;save latest error.
                pla                                    ;clean previous error off stack
                plp
                txa                                    ;restore latest error code to stack
                sec                                    ;set the carry to show error condition
                php                                    ;restore error status to stack
                pha                                    ;and the error code.
purge2          equ          *
                pla                                    ;report any errors that may have cropped up.
                plp
                rts
*
*
geteof          ldx          fcbptr                    ;index to end of file mark
                ldy          #c.eof                    ;and index to users call parameters
outeof          lda          fcb+fcbeof,x
                sta          (par),y
                inx
                iny
                cpy          #c.eof+3
                bne          outeof                    ;loop until all three bytes are moved.
                clc                                    ;no errors
                rts
*

; ####################################################################################################
; #   END OF FILE:  CLOSE.EOF
; #   LINES      :  374
; #   CHARACTERS :  21464
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  DESTROY
; ####################################################################################################

                page
*
newline         ldy          #c.isnewl                 ;adjust newline status for open file.
                lda          (par),y                   ;on or off?
                ldx          fcbptr                    ;it will be zero if off.
                sta          fcb+fcbnlmsk,x            ;set new line mask
                iny
                lda          (par),y                   ;and move in new 'new-line' byte.
                sta          fcb+fcbnewl,x
                clc
                rts                                    ;no error possible.
*
                page
*
getinfo         jsr          findfile                  ;look for file they want ot know about.
                bcc          gtinfo1                   ;branch if no errors.
                cmp          #badpath                  ;was it a root directory file?
                sec                                    ;(in case of no match)
                bne          ginfoerr
                lda          #$f0
                sta          dfil+d.stor               ;for get info, report proper storage type
                lda          #0                        ;force a count of free blocks.
                sta          reql
                sta          reqh
                ldx          vcbptr
                jsr          tkfrecnt                  ;take a fresh count of free blocks on this volume.
                ldx          vcbptr
                lda          vcb+vcbtfre+1,x           ;return total blocks and total in use.
                sta          reqh                      ;first transfer 'free' blocks to zpage for later subtract
                lda          vcb+vcbtfre,x             ; to determine the 'used' count
                sta          reql
                lda          vcb+vcbtblk+1,x           ;transfer to 'd.' table as aux i.d.
                sta          dfil+d.auxid+1            ;(total block count is considered aux i.d. for the volume)
                pha
                lda          vcb+vcbtblk,x
                sta          dfil+d.auxid
                sec                                    ;now subtract and report the number of blocks 'in use'
                sbc          reql
                sta          dfil+d.usage
                pla
                sbc          reqh
                sta          dfil+d.usage+1
gtinfo1         lda          dfil+d.stor               ;transfer bytes from there internal order to call spec
                lsr          a                         ; via 'inftabl' translation table.
                lsr          a
                lsr          a                         ;but first change storage type to
                lsr          a                         ; external (low nibble) format.
                sta          dfil+d.stor
                ldy          #c.cretime+1              ;index to last of users spec table.
gtinfo2         lda          inftabl-3,y
                and          #$7f                      ;strip bit used by setinfo
                tax
                lda          dfil,x                    ;move directory info to call spec. table.
                sta          (par),y
                dey
                cpy          #c.attr                   ;have all info bytes been sent?
                bcs          gtinfo2                   ;branch if not.
                clc                                    ;indicate no errors
ginfoerr        rts
                page
*
setinfo         jsr          findfile                  ;find what user wants...
                bcs          sinfoerr                  ;return any failure.
                lda          bubit                     ;discover if backup bit can be cleared.
                eor          #$20
                and          dfil+d.attr
                and          #$20
                sta          bkbitflg                  ;or preserve current...
                ldy          #c.modtime+1              ;init pointer to user supplied list.
setinf1         ldx          inftabl-3,y               ;get index into coresponding 'd.' table
                bmi          setinf2                   ;branch if we've got a non setable parameter.
                lda          (par),y
                sta          dfil,x
setinf2         dey                                    ;has user's request been satisfied?
                cpy          #c.attr
                bcs          setinf1                   ;no, move next byte.
*
                and          #$18                      ;make sure no illegal access bits were set!
                beq          setinf3                   ;branch if legal access
                lda          #accserr                  ;otherwise, refuse to do it.
                sec                                    ;indicate error.
sinfoerr        rts
*
setinf3         ldy          #c.moddate+1
                lda          (par),y                   ;was clock nul input?
                beq          setinf4
                jmp          drevise1                  ;end by updating directory.
*
setinf4         jmp          drevise                   ;update with clock also...
*
                page
*
rename          jsr          lookfile                  ;look for source (original) file.
                bcc          rname0                    ;branch if found.
                cmp          #badpath                  ;trying to rename a volume?
                bne          rnmeror                   ;no, return other error.
                jsr          renpath                   ;syntax new name.
                bcs          rnmeror
                ldy          pathbuf                   ;find out if only rootname for new name
                iny
                lda          pathbuf,y                 ;must be $ff if v-name only
                bne          rnbadpth                  ;branch if not single name.
                ldx          vcbptr                    ;text for open files before changing.
                lda          vcb+vcbstat,x
                bpl          rnamevol                  ;branch if volume not busy
                lda          #filbusy
rnmeror         sec
                rts
rnamevol        ldy          #0                        ;get newname's length.
                lda          pathbuf,y
                ora          #$f0                      ;(root file storage type)
                jsr          mvrotnam                  ;update root directory.
                bcs          rnamerr
                ldy          #0
                ldx          vcbptr                    ;update vcb also.
rnmevol         lda          pathbuf,y                 ;move new name to vcb.
                beq          rnmevol1
                sta          vcb,x
                iny                                    ;bump to next character.
                inx
                bne          rnmevol                   ;branch alwasy taken.
rnmevol1        clc                                    ;no errors
                rts
*
rname0          jsr          getnamptr                 ;set y to first char of path, x=0
rname1          lda          pathbuf,y                 ;move original name to gbuf
                sta          gbuf,x                    ; for later comparison with new name.
                bmi          rname2                    ;branch if last character has been moved.
                iny                                    ;otherwise, get the next one.
                inx
                bne          rname1                    ;branch always taken.
*
                page
rname2          jsr          renpath                   ;get new name syntaxed.
                bcs          rnamerr
                jsr          getnamptr                 ;set y to path, x to 0
                lda          pathbuf,y                 ;now compare new name with old name
rname3          cmp          gbuf,x                    ; to make sure that they are in the same directory.
                php                                    ;save result of compare for now,
                and          #$f0                      ;was last char really a count?
                bne          rname4                    ;branch if not.
                sty          rnptr                     ;save pointer to next name, it might be the last.
                stx          pnptr
rname4          plp                                    ;what was the result of the compare?
                bne          rname5                    ;branch if different character or count.
                inx                                    ;bump pointers.
                iny
                lda          pathbuf,y                 ;was that the last character?
                bne          rname3                    ;branch if not.
                clc                                    ;no-operation, names were the same.
                rts
*
rname5          ldy          rnptr                     ;index to last name in the chains.
                lda          pathbuf,y                 ;get last name length.
                sec
                adc          rnptr
                tay
                lda          pathbuf,y                 ;this byte should be $00!
                bne          rnbadpth                  ;branch if not.
                ldx          pnptr                     ;index to last of original name.
                lda          gbuf,x
                sec
                adc          pnptr
                tax
                lda          gbuf,x                    ;this byte should also be $00
                beq          rname6                    ;continue processing if it is.
*
rnbadpth        lda          #badpath
rnamerr         sec
                rts                                    ;report error.
*
rname6          jsr          lookfile                  ;test for duplicate file name.
                bcs          rname7                    ;branch if file not found, which is what we want!
                lda          #duperr                   ;new name already exists.
                sec                                    ;report duplicate.
                rts
                page
rname7          cmp          #fnferr                   ;was it a valid file not found?
                bne          rnamerr                   ;no, return other error code.
                jsr          setpath                   ;now syntax the pathname of the file to be changed.
                jsr          findfile                  ;get all the info on this one.
                bcs          rnamerr
                jsr          tstopen                   ;don't allow rename to occur if file is in use.
                lda          #filbusy                  ;anticipate error
                bcs          rnamerr
                lda          dfil+d.attr               ;test bit that says it's ok to rename
                and          #renamen
                bne          rname8                    ;branch if it's alright to rename.
                lda          #accserr                  ;otherwise report illegal access.
rname10         sec
                rts
*
rname8          equ          *
                lda          dfil+d.stor               ;find out which storage type.
                and          #$f0                      ;strip off name length.
                cmp          #dirtyp*16                ;is it a directory?
                beq          rname11
                cmp          #(tretyp+1)*$10             ;is it a seed, sapling, or tree?
                bcc          rname11
                lda          #cpterr
                bne          rname10
rname11         jsr          renpath                   ;well... since both names would go into the
                bcs          rnamerr                   ; directory, re-syntax the new name to get local name address.
                ldy          rnptr                     ;(y contains index to local name length)
                ldx          pathbuf,y                 ;adjust y to last char of new name.
                tya
                adc          pathbuf,y
                tay
rname9          lda          pathbuf,y                 ;move local name to dir entry workspace.
                sta          dfil+d.stor,x
                dey
                dex
                bne          rname9
                lda          dfil+d.stor               ;preserve file storage type.
                and          #$f0                      ;strip off old name length.
                tax
                ora          pathbuf,y                 ;add in new name's length
                sta          dfil+d.stor
                cpx          #dirtyp*16                ; that file must be changed also.
                bne          rnamdone                  ;branch if not directory type.
                page
                lda          dfil+d.frst               ;read in 1st (header) block of sub-dir
                ldx          dfil+d.frst+1
                jsr          rdblk
                bcs          rnamerr                   ; report errors
                ldy          rnptr                     ;change the header's name to match the owner's new name.
                lda          pathbuf,y                 ; get local name length again
                ora          #hedtyp*16                ;assume it's a header.
                jsr          mvrotnam
                bcs          rnamerr
rnamdone        jmp          drevise1                  ;end by updating all path directories
*
*
mvrotnam        ldx          #0
mvhednam        sta          gbuf+4,x
                inx
                iny
                lda          pathbuf,y
                bne          mvhednam
                jmp          wrtgbuf                   ;write changed header block.
*
*
renpath         ldy          #c.nwpath                 ;get address to new pathname.
                lda          (par),y
                iny
                sta          tpath
                lda          (par),y                   ;set up for syntaxing routine (synpath).
                sta          tpath+1
                jmp          synpath                   ;go syntax it. (returns last local name length in y).
*
getnamptr       ldy          #0                        ;return pointer to first name of path.
                bit          prfxflg                   ;is this a prefixed name?
                bmi          getnptr                   ;branch if not.
                ldy          newpfxptr
getnptr         ldx          #0
                rts
*
                page
*
destroy         jsr          findfile                  ;look for file to be wiped out.
                bcs          desterr                   ;pass back any error.
                jsr          tstopen                   ;is this file open?
                lda          totent
                bne          desterr1                  ;branch if file open.
*
dstroy1         lda          #0                        ;force proper free count in volume.
                sta          reql                      ;(no disk access occurs if already proper)
                sta          reqh
                jsr          tsfrblk
                bcc          dstroy2
                cmp          #ovrerr                   ;was it just a full disk?
                bne          desterr                   ;nope, report error.
*
dstroy2         lda          dfil+d.attr               ;make sure it's ok to destroy this file.
                and          #dstroyen
                bne          dstroy3                   ;branch if ok.
                lda          #accserr                  ;tell user it's not kosher.
                jsr          syserr                    ;(returns to caller of destory)
*
dstroy3         lda          devnum
                jsr          twrprot1                  ;before going thru deallocation,
                bcs          desterr                   ; test for write protected hardware.
                lda          dfil+d.frst               ;"detree" needs first block addr.
                sta          firstbl
                lda          dfil+d.frst+1
                sta          firstbh
                lda          dfil+d.stor               ;find out which storage type.
                and          #$f0                      ;strip off name length.
                cmp          #(tretyp+1)*$10             ;is it a seed, sapling, or tree?
                bcc          dstree                    ;branch if it is.
                jmp          dstdir                    ;otherwise test for directory destroy.
*
desterr1        lda          #filbusy
desterr         sec                                    ;inform user that file can't be destroyed at this time.
                rts
*
                page
dstree          equ          *                         ;destroy a tree file.
                sta          stortype                  ;save storage type.
                ldx          #5
                lda          #0                        ;set "detree" input variables
dstre1          sta          stortype,x                ;variables must be
                dex                                    ; in order:deblock, dtree, dsap, dseed
                bne          dstre1                    ;loop until all set to zero.
                lda          #2
                sta          dseed+1                   ;this avoids an extra file i/o.
*
********************** see rev note #73 **********************
********************* see rev note #49 **********************
********************** see rev note #41 *********************
*
                inc          delflag                   ; don't allow detree to zero index blocks.
                jsr          detree                    ;make trees and saplings into seeds
                dec          delflag                   ; reset flag.
**************************************************************
                bcs          desterr                   ;(de-evolution).
dstlast         ldx          firstbh
                lda          firstbl                   ;now deallocate seed.
                jsr          dealloc
                bcs          desterr
*
                lda          #0                        ;update directory to free entry space.
                sta          dfil+d.stor
                cmp          h.fcnt                    ; file entry wrap?
                bne          dst1                      ; branch if no carry adjustment
                dec          h.fcnt+1                  ; take carry from high byte of file entries
dst1            dec          h.fcnt                    ; mark header with one less file
*
                jsr          upbmap
                bcs          desterr
                jsr          dvcbrev                   ;go update block count in vcb.
                jmp          drevise                   ;update directory last...
*
*
dvcbrev         ldy          vcbptr
                lda          deblock
                adc          vcb+vcbtfre,y
                sta          vcb+vcbtfre,y             ;update current free block count.
                lda          deblock+1
                adc          vcb+vcbtfre+1,y
                sta          vcb+vcbtfre+1,y
                lda          #0                        ;force rescan from first bitmap
                sta          vcb+vcbcmap,y
                rts
*
*
                page
*
dstdir          cmp          #dirtyp*16                ;is this a directory file?
                bne          drcpterr                  ;no, report file incompatable.
*
dsdir1          jsr          fndbmap                   ;make sure a buffer is available for the bitmap.
                bcs          dsdirerr
                lda          dfil+d.frst               ;read in first block of directory into gbuf.
                sta          bloknml
                lda          dfil+d.frst+1
                sta          bloknmh
                jsr          rdgbuf
                bcs          dsdirerr
                lda          gbuf+hcent+4              ;find out if any files exist on this directory.
                bne          dsdiracc                  ;branch if any exist.
                lda          gbuf+hcent+5
                beq          dsdir1a
dsdiracc        lda          #accserr
                jsr          syserr
*
dsdir1a         sta          gbuf+4                    ;make it an invalid subdir.
                jsr          wrtgbuf
                bcs          dsdirerr
dsdir2          lda          gbuf+2                    ;get forward link.
                cmp          gbuf+3                    ;test for no link.
                bne          dsdir3
                cmp          #0
                beq          dstlast                   ;if no link, then finished.
dsdir3          ldx          gbuf+3
                jsr          dealloc                   ;free this block.
                bcs          dsdirerr
                lda          gbuf+2
                ldx          gbuf+3
                jsr          rdblk
                bcc          dsdir2                    ;loop until all are freed.
dsdirerr        rts
*
drcpterr        lda          #cpterr                   ;file is not compatable.
                jsr          syserr                    ;give up.
*
fcbused         equ          *                         ; mark as fcb as dirty so
* the directory will be flushed on 'flush'
                pha
                tya
                pha                                    ; save regs
                ldy          fcbptr
                lda          fcb+fcbdirty,y            ; fetch current fcbdirty byte
                ora          #fcbmod                   ; mark fcb as dirty
                sta          fcb+fcbdirty,y            ; save it back
                pla
                tay                                    ; and restore regs
                pla
                rts

; ####################################################################################################
; #   END OF FILE:  DESTROY
; #   LINES      :  399
; #   CHARACTERS :  21645
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  DETREE
; ####################################################################################################

                page
*
* "detree" deallocates blocks from tree files.
*
* it is assumed that the device preselected and the 'gbuf' may be used.
*
* on entry the following values must be set:
*   stortype = storage type in upper nibble, lower nibble is undisturbed.
*   firstbl & firstbh = first block of file (index or data)
*   deblock = 0 (see below)
*   dtree = ptr to 1st block with stuff to be deallocated at tree level.
*   dsap = ptr to 1st block at sapling level
*   dseed = byte (0-511) position to be zeroed from (inclusive).
*
* on exit:
*   stortype = modified result of storage type (if applicable)
*   firstbl & h = modified if storage type changed.
*   deblock = total number of blocks freed at all levels.
*   dtree, dsap, dseed unchanged.
*
* to trim a tree to a seed file, both dtree and dsap must be zero.
* to go from tree to sapling, dtree alone must be zero.
*
*
detree          lda          stortype                  ;which flavor of tree?
                cmp          #$20                      ;is it a 'seed' (<=$1f)
                bcc          seedeal                   ;branch if yes.
                cmp          #$30                      ;maybe a 'sapling'?
                bcc          sapdeal
                cmp          #$40                      ;well, at least be certain it's a 'tree'.
                bcc          tredeal                   ;branch if it is.
* ----------------- see rev note 22 ----------------------------
                lda          #alcerr                   ;block allocation error
* --------------------------------------------------------------
                jsr          sysdeath                  ;should never have been called.
*
seedeal         jmp          seedel0
sapdeal         jmp          sapdel0
*
*
tredeal         lda          #$80
                sta          topdest                   ;for tree top, start at end, work backwards.
tredel1         jsr          drdfrst                   ;read specified first block into gbuf.
                bcs          bummerr                   ;return all errors.
                ldy          topdest                   ;get current pointer to top indexes.
                cpy          dtree                     ;have enough sapling indexes been deallocated?
                beq          tredel7                   ;yes, now deallocate top guys!
                ldx          #7                        ;buffer up to 8 sapling index block addrs.
tredel2         lda          gbuf,y                    ;fetch low block address
                sta          dealbufl,x                ; and save it.
                ora          gbuf+$100,y               ;is it a real block that is allocated?
                beq          tredel3                   ;branch if phantom block.
                lda          gbuf+$100,y               ;fetch hi block addr.
                sta          dealbufh,x                ; and save it.
                dex                                    ;decrement and test for dealc buf filled.
                bmi          tredel5                   ;branch if we've fetched 8 addresses.
*
                page
tredel3         dey                                    ;look now for end of deallocation limit.
                cpy          dtree                     ; is this the last position on tree level?
                bne          tredel2                   ;branch if not.
                iny
                lda          #0                        ;fill rest of dealc buffer with nul addresses.
tredel4         sta          dealbufl,x
                sta          dealbufh,x
                dex
                bpl          tredel4                   ;loop until filled.
*
tredel5         dey                                    ;decrement to prepare for next time.
                sty          topdest                   ;save index.
                ldx          #7
tredel6         stx          dtmpx                     ;save index to dealc buf.
                lda          dealbufl,x
                sta          bloknml
                ora          dealbufh,x                ;are we finished?
                beq          tredel1                   ;branch if done with this level.
                lda          dealbufh,x                ;complete address with hi byte,
                sta          bloknmh
                jsr          rdgbuf                    ;read sapling level into gbuf.
                bcs          bummerr                   ;return any errors.
                jsr          dealblk                   ;go free all data indexes in this block.
                bcs          bummerr
                skp          1
**************** see rev note #73 ******************
                jsr          wrtgbuf
                bcs          bummerr
                skp          1
                ldx          dtmpx                     ;restore index to dealc buff.
                dex                                    ;are there more to free?
                bpl          tredel6                   ;branch if there are.
                bmi          tredel1                   ;branch always to do next bunch.
*
dtredone        equ          *
dsapdone        clc                                    ;indicate no errors.
bummerr         rts                                    ;return point for errors.
*
*
tredel7         ldy          dtree                     ;now deallocate all tree level
                iny                                    ; blocks greater than specified block.
                jsr          dalblk1                   ;(tree top in gbuf)
                bcs          bummerr                   ;report any errors.
                jsr          wrtgbuf                   ;write updated top back to disk.
                bcs          bummerr
                ldy          dtree                     ;no figure out if tree can become sapling
                beq          tredel8                   ;branch if it can!
                lda          gbuf,y                    ;otherwise, continue with partial
                sta          bloknml                   ; deallocation of last sapling index.
                ora          gbuf+$100,y               ;is there such a sapling index block?
                beq          dtredone                  ;all done if not!
                lda          gbuf+$100,y               ;read in sapling level to be modified.
                sta          bloknmh
                jsr          rdgbuf                    ;read 'highest' sapling index into gbuf.
                bcc          sapdel1
                rts
*
*
tredel8         jsr          shrink                    ;shrink tree to sapling.
                bcs          bummerr
*
*
sapdel0         jsr          drdfrst                   ;read specified only sapling level index into gbuf.
                bcs          bummerr
sapdel1         ldy          dsap                      ;fetch pointer to last of desirable indexes
                iny                                    ; bump to the first undesirable.
                beq          sapdel2                   ;branch if all are desirable.
                jsr          dalblk1                   ;deallocate all indexes above appointed.
                bcs          bummerr
                jsr          wrtgbuf                   ;update disk with remaining indexes.
                bcs          bummerr
*
sapdel2         ldy          dsap                      ;now prepare to cleanup last data block.
                beq          sapdel4                   ;branch if there is a posiblity of making it a seed.
sapdel3         lda          gbuf,y                    ;fetch low order data block addr.
                sta          bloknml
                ora          gbuf+$100,y               ;is it a real block?
                beq          dsapdone                  ;we're done if not.
                lda          gbuf+$100,y
                sta          bloknmh
                jsr          rdgbuf                    ;go read data block into gbuf.
                bcc          seedel1                   ;branch if good read
                rts                                    ;otherwise return error.
*
sapdel4         lda          dtree                     ;is both tree and sap levels zero?
                bne          sapdel3                   ;branch if not.
                jsr          shrink                    ;reduce this sap to a seed.
                bcs          bumerr1
*
* if no error, drop into seedel0
*
seedel0         jsr          drdfrst                   ;go read only data block.
                bcs          bumerr1                   ;report any errors.
seedel1         ldy          dseed+1                   ;check hi byte for no deletion
                beq          seedel2                   ;branch if all of second page is to be deleted.
                dey                                    ;if dseed>$200 then were all done!
                bne          dseedone                  ;branch if thats the case.
                ldy          dseed                     ;clear only bytes >= dseed.
seedel2         lda          #0
seedel3         sta          gbuf+$100,y               ;zero out unwanted data.
                iny
                bne          seedel3
                ldy          dseed+1                   ;was that all?
                bne          seedel5                   ;branch if it was.
                ldy          dseed
seedel4         sta          gbuf,y
                iny
                bne          seedel4
seedel5         jmp          wrtgbuf                   ;update data block to disk.
*
dseedone        clc                                    ;indicate no error.
bumerr1         rts                                    ;return error status.
*
drdfrst         lda          firstbl                   ;read specified first block into gbuf.
                ldx          firstbh
                jmp          rdblk                     ;go do it!
                skp          1
**************** see rev note #73 ******************
                skp          1
************************************************
* beware that dealloc may bring in a new bitmap block and
* may destroy locations 46 and 47 which use to point
* to the current index block.
************************************************
                skp          1
shrink          ldx          firstbh                   ;first deallocate top block.
                txa
                pha
                lda          firstbl
                pha                                    ;save block address of this index block
                jsr          dealloc                   ;go do it.
                pla
                sta          bloknml                   ;set master of sapling index block address
                pla
                sta          bloknmh                   ;
                bcs          bumerr2                   ;report any errors.
                lda          gbuf                      ;get first block at lower level
                sta          firstbl
                lda          gbuf+$100
                sta          firstbh
                skp          1
                ldy          #$0
                jsr          swapme
                skp          1
                sec                                    ;now change file type, from
                lda          stortype                  ; tree to sapling,
                sbc          #$10                      ; or from sapling to seed!
                sta          stortype
                skp          1
                jsr          wrtgbuf
                skp          1
*clc
bumerr2         rts                                    ;return error status.
*
*
dealblk         ldy          #0                        ;begin at the beginning.
dalblk1         lda          bloknml                   ;save disk address of
                pha                                    ; gbuf's data.
                lda          bloknmh
                pha
dalblk1a        sty          saptr                     ;save current index.
                lda          gbuf,y                    ;get address (low) of block to be deallocated.
                cmp          gbuf+$100,y               ;test for nul block.
                bne          dalblk2                   ;branch if not nul.
                cmp          #0
                beq          dalblk3                   ;skip it if nul.
dalblk2         ldx          gbuf+$100,y               ;get the rest of the block address.
                jsr          dealloc                   ;free it up on volume bit map.
                bcs          dalblkerr                 ;return any error.
                ldy          saptr                     ;get index to sapling level index block again.
                skp          1
                jsr          swapme
                skp          1
*
**************** see rev note #73 ******************
****************** see rev note #49 *****************
******************** see rev note #41 ***********************
*
* lda delflag ; are we being called from delete?
* bne dalblk3 ; yes, so don't zero index blocks!!
*************************************************************
*lda #0
*sta gbuf,y
*sta gbuf+$100,y ;remove address form index block.
dalblk3         iny                                    ;point at next block address.
                bne          dalblk1a                  ;branch if more to deallocate (or test).
                clc                                    ;indicate no error.
dalblkerr       tax                                    ;save error code, if any.
                pla                                    ;restore bloknml&h
                sta          bloknmh
                pla
                sta          bloknml
                txa                                    ;restore return code.
                rts
*
                skp          1
**************** see rev note #73 ******************
                skp          1
swapme          lda          delflag                   ;are we swapping or 0ing ?
                bne          swapme1                   ;skip if swapping
                tax                                    ;make x a 0
                skp          1
****************** see rev note 75 ********************
                beq          swapme2                   ;0 the index  (always taken)
                skp          1
swapme1         ldx          gbuf+$100,y               ;get index, hi
                lda          gbuf,y                    ;get index, lo
                skp          1
swapme2         sta          gbuf+$100,y               ;save index, hi
                txa
                sta          gbuf,y                    ;save index, lo
                rts                                    ;we done

; ####################################################################################################
; #   END OF FILE:  DETREE
; #   LINES      :  270
; #   CHARACTERS :  14617
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  MEMMGR
; ####################################################################################################

                page
alcbuffr        ldy          #c.bufptr+1               ;index to user specified buffer
alcbufr1        lda          (par),y                   ;this buffer must be on a page boundary.
                tax                                    ;save in x for validation
                cmp          #$8
                bcc          obadbuf                   ;cannot be lower than video!
                cmp          #$bc                      ;nor greater than $bb00
                bcs          obadbuf                   ; since it would wipe out globals...
                sta          datptr+1
                dey
                lda          (par),y                   ;low addr should be zero!
                sta          datptr
                bne          obadbuf                   ;branch if it isn't
                inx                                    ;add 4 pages for 1k buffer
                inx
                inx
                inx
alcbufr2        dex                                    ;test for conflicts
                jsr          cmembit                   ;test for free buffer space
                and          memtabl,y                 ;report memory conflict.
                bne          obadbuf                   ; if any...
                cpx          datptr+1                  ;test all four pages.
                bne          alcbufr2
                inx                                    ;add 4 pages again for allocation.
                inx
                inx
                inx
alcbufr3        dex                                    ;set proper bits to 1
                jsr          cmembit
                ora          memtabl,y                 ; to mark it's allocation.
                sta          memtabl,y
                cpx          datptr+1                  ;set all four pages.
                bne          alcbufr3
                ldy          fcbptr                    ;now calculate buffer number.
                lda          fcb+fcbrefn,y
                asl          a                         ;buffer number=(entnum)*2
                sta          fcb+fcbfbuf,y             ;save it in fcb.
                tax                                    ;use entnum*2 as index to global buffer addr tables.
                lda          datptr+1                  ;get addr already validated as good.
                sta          gl.buff-1,x               ;store hi addr (entnums start at 1, not zero)
                clc
                rts                                    ;all done allocating buffers.
*
obadbuf         lda          #badbuf                   ;tell user buffer is in use or not legal otherwise.
                sec                                    ;indicate error.
                rts
*
getbufadr       equ          *
                tax                                    ;index into global buffer table.
                lda          gl.buff-2,x               ;low buffer addr
                sta          bufaddrl
                lda          gl.buff-1,x               ;and high addr.
                sta          bufaddrh
                rts
*
relbuffr        jsr          getbufadr                 ;preserve buf adr in 'bufaddr'
                ora          #$00                      ;returns high buffer addr in acc.
                beq          relbuf1                   ;branch if unallocated buffer space.
                lda          #0                        ;take address out of buffer list.
                sta          gl.buff-1,x               ;(x was set up by getbufadr)
                sta          gl.buff-2,x
freebuf         ldx          bufaddrh                  ;get hi addr of buffer again.
                inx                                    ;add 4 pages to account for 1k space
                inx
                inx
                inx
frebuf1         dex                                    ;drop to next lower page.
                jsr          cmembit                   ;get bit and posn to memtabl of this page
                eor          #$ff                      ;invert mask.
                and          memtabl,y                 ;mark addr as free space now.
                sta          memtabl,y
                cpx          bufaddrh                  ;all pages freed yet?
                bne          frebuf1                   ;branch if not.
relbuf1         clc                                    ;indicate no error.
                rts
*
* calculate memory allocation bit position
*  entry: x=hi addr of buffer, low addr assumed zero.
*
*  exit: acc=allocation bit mask, x=unchanged, y=pointer to memtabl byte.
*
cmembit         txa                                    ;move page address to acc.
                and          #7                        ;which page in any 2k set?
                tay                                    ;use as index to determine
                lda          whichbit,y                ; bit position representation.
                pha                                    ;save bit position mask for now.
                txa                                    ;get page address again.
                lsr          a
                lsr          a                         ;now determine 2k set.
                lsr          a
                tay                                    ;return it in y.
                pla                                    ;restore bit mask.
                rts                                    ;return bit position in a&y, pointer to memtabl in x.
*
valdbuf         lda          usrbuf+1                  ;get high addr of user's buffer
                cmp          #2                        ;must be greater than page 2
                bcc          obadbuf                   ;report bad buffer.
                skp          1
                ldx          cbytes+1
                lda          cbytes                    ;get cbytes-1 value.
                sbc          #1                        ;(carry is set)
                bcs          vldbuf0
                dex
vldbuf0         clc
                adc          usrbuf                    ;calculate end of request addr.
                txa                                    ;do hi addr.
                adc          usrbuf+1                  ;all we care about is final addr.
                tax                                    ;must be less than $bf (globals)
                cpx          #$bf
                bcs          obadbuf
                inx                                    ;loop thru all  affected pages.
vldbuf1         dex                                    ;check next lower page.
                jsr          cmembit
                and          memtabl,y                 ;if zero then no conflict
                bne          obadbuf                   ;branch if conflict...
                cpx          usrbuf+1                  ;was that the last (lowest) page?
                bne          vldbuf1                   ;branch if not.
                clc                                    ;indicate all pages ok.
                rts                                    ;all done here
*
                page
getbuf          ldy          #c.bufadr                 ;give user address of file buffer
                lda          bufaddrl                  ; referenced by refnum.
                sta          (par),y
                iny
                lda          bufaddrh
                sta          (par),y                   ;no errors possible if this routine is called.
                clc
                rts
*
setbuf          ldy          #c.bufadr+1
                jsr          alcbufr1                  ;allocate new buffer address over old one
                bcs          sbuferr                   ;report any conflicts immediately
                lda          bufaddrh
                sta          usrbuf+1
                lda          bufaddrl
                sta          usrbuf
                jsr          freebuf                   ;now free address space of old buffer.
                ldy          #0
                ldx          #3
setbuf1         lda          (usrbuf),y                ;move all four pages of the buffer to new location.
                sta          (datptr),y
                iny
                bne          setbuf1
                inc          datptr+1
                inc          usrbuf+1
                dex
                bpl          setbuf1
                clc                                    ;indicate all is well...
sbuferr         rts                                    ;all done.
                page
****************************************************
*
*  this is the routine that moves the 3 pages of dispatcher 1
*  from $d100 of the alt 4k bank to its execution address ($1000).
*  since it is in the mli and must swap the $d000-$dfff banks,
*  it must be resident at all times above $e000.
*
****************************************************
                skp          2
* prodos16 patches into this area.
* if this code moves from $fcd5 then
* prodos16 must change.
                skp          2
calldisp        equ          *
                lda          ramin2
                lda          ramin2                    ;bring in the other $d000 space
                ldy          #3
svzpg           lda          0,y                       ;save zero page locations 0-3
                pha                                    ;  since we will use them as pointers
                dey
                bpl          svzpg
                lda          #<dispadr                 ;destination address of user-code
                sta          3
                lda          #$d1                      ;dispatcher is stored at $d100-$d3ff
                sta          1
                lda          #0
                sta          0
                sta          2
                tay                                    ;y will be 0 now
                ldx          #3                        ;3 pages of code to move
mvpge           dey                                    ;nifty routine to move a page of code
                lda          (0),y                     ;move all 255 bytes on the page
                sta          (2),y
                tya
                bne          mvpge
                inc          1                         ;move pointers to next page
                inc          3
                dex                                    ;move all pages needed
                bne          mvpge
************************** see rev note #34 **********************
*pla ;restore the zero-page locations
******************************************************************
* ldy #$fc ;use wraparound from $ffff to $0
* restzpg pla  ; to restore z-pg locations used.
* sta $ff04,y
* iny
* bne restzpg
* fall into this code with 'x'=$00
                skp          1
yy1              equ          *
                pla                                    ;recall zero page bytes
                sta          $00,x                     ;
                inx                                    ;next byte please
                cpx          #$04                      ;move 4 only
                bcc          yy1                        ;loop til done
                nop                                    ;keep code same length
                skp          2
* prodos16 bra's to here with code patched
* over code above.  if this code moves
* then prodos16 must change.
                skp          2
                lda          ramin
                lda          ramin                     ;swap mli's $d000 space back in.
                lda          #>dispadr
                sta          reset                     ;set up the reset vector
                lda          #<dispadr                 ;  to dispatch entry
                sta          reset+1
                eor          #$a5                      ;set up power up byte
                sta          reset+2
                jmp          dispadr
                page
* -------------------- see rev note 15 --------------------------
*  this is the (goadr) for a ram based driver located in the
*    aux language card.  it must do housekeeping and then jsr
*    to auxgo.  upon return, status must be restored before
*    leaving with an rts.
*
*  since it is in the mli and must swap the $d000-$dfff banks,
*    it must be resident at all times above $e000.
*
*********************************************************************
**                                                                 **
**  restriction: in order to absolutely tell a disk ][ with a      **
**   device id of 0 from a ram based driver with a device id of 0, **
**   this driver must not, repeat not, begin on a page boundary!   **
**                                                                 **
*********************************************************************
*
ramdrvr         equ          *
                php                                    ;save the processor status
                pla                                    ;get status into acc
                pha
                clv                                    ;clear the overflow flag
                and          #$4                       ;check for interrupts disabled (flag on)
                beq          *+5                       ;branch to sei if not
                bit          ramdrtn                   ;set overflow flag on if int flag was on
                sei                                    ;disable interrupts since we are going to aux lc
                lda          ramin2
                lda          ramin2                    ;swap in other $d000 space
                sec                                    ;  and set carry as a process flag for
                ldx          #$5                       ;  lc.  get ready to move 5 param bytes,
                jsr          auxgo                     ;  and then go!
*
*  ok, we're back (i hope) with error code in acc and error stat
*  in carry.
*
                sta          serr                      ;save error code in serr
                lda          ramin
                lda          ramin                     ;restore first $d000 bank
                plp                                    ;restore processor status
                clc
                lda          serr                      ;in case call is direct & needs err code
                beq          ramdrtn
                sec                                    ;set carry on an error code not 0
ramdrtn         rts                                    ;  and return
*
*
*********** see rev notes #20,#42 *****
*
*** dobus is the setup and caller for the atp driver.
*** since the driver resides in bank 2, this calling code must
*** reside at or above $e000.
*
dobus           equ          *
                sta          ramin2                    ; this should be all that is needed for b2 r/w.
                jsr          network                   ; call the atp driver.
                sta          ramin                     ; swap back bank 1 preserving status.
                rts                                    ; errors will be returned by driver.
***************************************

; ####################################################################################################
; #   END OF FILE:  MEMMGR
; #   LINES      :  478
; #   CHARACTERS :  25276
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  DATATBLS
; ####################################################################################################

                page
* ---- added call $41 & its count - see rev note 20 --------
scnums          equ          *
                dfb          $d3,0,0,0                 ;(zeros are reserved for bfm)
                dfb          $40,$41,$00,0             ;(zero is reserved for interrupt calls)
                dfb          $80,$81,$82,$65
                dfb          $c0,$c1,$c2,$c3
                dfb          $c4,$c5,$c6,$c7
                dfb          $c8,$c9,$ca,$cb
                dfb          $cc,$cd,$ce,$cf
                dfb          $00,$d0,$d1,$d2           ;zero is non-existant.
*
pcntbl          equ          *                         ;parameter counts for the calls
                dfb          2,$ff,$ff,$ff
                dfb          2,1,$ff,$ff
                dfb          3,3,0,4
                dfb          7,1,2,7
                dfb          $a,2,1,1
                dfb          3,3,4,4
                dfb          1,1,2,2
                dfb          $ff,2,2,2
*
                page
*
************** see rev note #en2 *****************
*
*
**********************************
*
cmdtable        equ          *
                dw           create
                dw           destroy
                dw           rename
                dw           setinfo
                dw           getinfo
                dw           online
                dw           setprefx
                dw           getprefx
                dw           open
                dw           newline
                dw           read
                dw           write
                dw           close
                dw           flush
                dw           setmark
                dw           getmark
                dw           seteof
                dw           geteof
                dw           setbuf
                dw           getbuf
*
disptch         equ          *
                dfb          prepath+pretime+0         ;create
                dfb          prepath+pretime+1         ;destroy
                dfb          prepath+pretime+2         ;rename
                dfb          prepath+pretime+3         ;setinfo
                dfb          prepath+4                 ;getinfo
                dfb          5                         ;volume
                dfb          6                         ;setprefix, pathname moved to prefix buffer
                dfb          7                         ;getprefix
                dfb          prepath+8                 ;open
                dfb          preref+$9                 ;newline
                dfb          preref+$a                 ;read
                dfb          preref+$b                 ;write
                dfb          pretime+$c                ;close
                dfb          pretime+$d                ;flush, refnum may be zero to flush all.
                dfb          preref+$e                 ;setmark
                dfb          preref+$f                 ;getmark
                dfb          preref+$10                ;set eof
                dfb          preref+$11                ;get eof
                dfb          preref+$12                ;set buffer address (move)
                dfb          preref+$13                ;get buffer address
*
                page
dinctbl         dfb          1,0,0,2,0                 ;table to increment directory usage/eof counts.
*
*
pass            dfb          $75
;asc "huston!"
*
*
sostmpl         dfb          0
sostmph         dfb          0
*
xdosver         dfb          $0,0,$c3,$27,$d,0,0,0
compat          equ          xdosver+1
*
rootstuf        dfb          $f,2,0,4
                dfb          0,0,8,0
*
*
whichbit        dfb          $80,$40,$20,$10
                dfb          8,4,2,1
*
*
* the following table is used in the 'open5' loop (posn/open).
*
ofcbtbl         dfb          fcbfrst,fcbfrst+1,fcbuse,fcbuse+1
                dfb          fcbeof,fcbeof+1,fcbeof+2
*
* the following with $80+ are ignored by setinfo
*
inftabl         dfb          d.attr,d.filid,d.auxid,d.auxid+1
                dfb          $80+d.stor,$80+d.usage,$80+d.usage+1,d.moddt
                dfb          d.moddt+1,d.modtm,d.modtm+1,d.credt
                dfb          d.credt+1,d.cretm,d.cretm+1
*
*
********************* see rev note #36 *********************
*
death           asc          " RESTART SYSTEM    "
************************************************************
*
******************* see rev note #en2 **********************
*
***********************************************************

; ####################################################################################################
; #   END OF FILE:  DATATBLS
; #   LINES      :  144
; #   CHARACTERS :  5433
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  WRKSPACE
; ####################################################################################################

                page
*
own.blok        dw           $0000
own.ent         db           0
own.len         db           0
*
h.credt         dw           $0000                     ;directory creation date
                dw           $0000                     ;directory creation time
                db           0                         ;version under which this directory was created
                db           0                         ;earliest version that it's compatable with
h.attr          db           0                         ;attributes (protect bit, etc.)
h.entln         db           0                         ;length of each entry in this directory.
h.maxent        db           0                         ;maximum number of entries per block
h.fcnt          dw           $0000                     ;current number of files in this directory
h.bmap          dw           $0000                     ;address of first allocation bit map
h.tblk          dw           $0000                     ;total number of blocks on this unit
*
d.dev           db           0                         ;device number of this directory entry
d.head          dw           $0000                     ;address of <sub> directory header
d.entblk        dw           $0000                     ;address of block which contains this entry
d.entnum        db           0                         ;entry number within block.
dfil            equ          *
d.stor          equ          *-dfil                    ;storage type * 16 + file name length
                db           0
; *-dfil ; file name
                ds           15,0
d.filid         equ          *-dfil                    ;user's identification byte
                db           0
d.frst          equ          *-dfil                    ;first block of file
                dw           $0000
d.usage         equ          *-dfil                    ;number of blocks currently allocated to this file
                dw           $0000
d.eof           equ          *-dfil                    ;current end of file marker
                dfb          0,0,0
d.credt         equ          *-dfil                    ;date of file's creation
                dw           $0000
d.cretm         equ          *-dfil                    ;time of file's creation
                dw           $0000
d.sosver        equ          *-dfil                    ;sos version that created this file
                db           0
d.comp          equ          *-dfil                    ;backward version compatabilty
                db           0
d.attr          equ          *-dfil                    ;'protect', read/write 'enable' etc.
                db           0
d.auxid         equ          *-dfil                    ;user auxillary identifacation
                dw           $0000
d.moddt         equ          *-dfil                    ;file's last modification date
                dw           $0000
d.modtm         equ          *-dfil                    ;file's last modification time
                dw           $0000
d.dhdr          equ          *-dfil                    ;header block address of file's directory
                dw           $0000
*
scrtch          ds           4,0                       ;scratch area for allocation address conversion
oldeof          dfb          0,0,0                     ; temp used in w/r
oldmark         dfb          0,0,0                     ; used by 'rdposn' and 'write'
*
xvcbptr         dfb          0                         ;used in 'cmpvcb' as a temp.
vcbptr          db           0
fcbptr          db           0
fcbflg          db           0
*
*
reql            db           0
reqh            db           0
levels          db           0
totent          db           0
entcntl         db           0
entcnth         db           0
cntent          db           0
nofree          db           0
bmcnt           db           0
saptr           db           0
pathcnt         db           0
p.dev           db           0
p.blok          dw           $0000
bmptr           db           0
basval          db           0
half            db           0
*
*
                page
*
* bit map info tables (a & b)
*
bmastat         db           0
bmadev          db           0
bmadadr         dw           $0000
bmacmap         db           0                         ; similar to vcbcmap
*
tposll          db           0
tposlh          db           0
tposhi          db           0
rwreql          db           0
rwreqh          db           0
bulkcnt         db           0
nlchar          db           0
nlmask          db           0
ioaccess        db           0                         ;has a call been made to disk device handler?
cmdtemp         db           0                         ;test refnum, time, and dskswtch for (pre)processing.
*
bkbitflg        db           0                         ;used for drevise to set or clear back up bit.
duplflag        db           0                         ;difference between vnferr and dupvol by synpath
vcbentry        db           0                         ; pointer to current vcb entry
*
*
*
* xdos temporaries added....
*
command         db           0
namcnt          db           0
rnptr           db           0
pnptr           equ          *
namptr          db           0
vnptr           db           0
prfxflg         db           0
tempx           db           0
cferr           db           0
*
*
* the following are used for deallocation temps.
*
firstbl         db           0
firstbh         db           0
stortype        db           0
deblock         dw           $0000
dtree           db           0
dsap            db           0
dseed           dw           $0000
topdest         db           0
dtmpx           db           0
dealbufl        ds           8,0
dealbufh        ds           8,0
*
*
loklst          equ          dealbufl
*
cbytes          dw           $0000
                db           $00                       ;cbytes+2 must always be zero!!! see "calcmark"
*
bufaddrl        db           0
bufaddrh        db           0                         ;buffer allocation, getbuffr, and release buffer temps.
*
svstack         ds           $10,0
svzerop         ds           $6,0
goadr           dw           $0000
*
******************* see rev note #73 ********************
******************** see rev note #49 ***************
************** see rev note #41 *************
delflag         ds           1,0                       ; used by detree to know if called from delete
*********************************************
*
************** see rev note #en2 *************
*********************************************
                skp          2
                db           '(C)1983-87APPLE'
                skp          2
                ds           $feff-*,0
                skp          2
*********************************************************
*
* this flag is set in the loader indicating whether the
*  machine is a cortland.
*
*
cortflag        dfb          0                         ;0=>non cortland / 1=>cortland
*
**************** see rev note #61 ***********************

; ####################################################################################################
; #   END OF FILE:  WRKSPACE
; #   LINES      :  172
; #   CHARACTERS :  7133
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
; ####################################################################################################
; #   PROJECT  :  .DS_Store
; #   FILE NAME:  ROM
; ####################################################################################################

                sbtl         'lang. cd. irq, nmi, & reset'
                org          $ff9b
*
nmi             equ          $3fb
acc             equ          $45
*
lanirq          equ          *
                pha
                lda          acc
                sta          old45
                pla
                sta          acc
                pla                                    ;get status register from stack.
                pha                                    ;(and restore it!)
                and          #$10                      ;is it a break or interupt
                bne          lbreak                    ;branch if break
                lda          $d000                     ;get bankid
                eor          #$d8                      ;is the system active?
                beq          sysactv                   ;branch if it is.
                lda          #$ff
sysactv         sta          intbankid
                sta          afbank
                lda          #<aftirq
                pha                                    ;set up return address
                lda          #>aftirq
                pha
                lda          #4                        ;status reg w/int flag set
                pha
lbreak          lda          #<romirq                  ;push rom entry also
                pha
                lda          #>romirq
                pha
gorom           sta          romin                     ;switch to rom (hits rts immediately).
*
lreset          lda          rreset+1
                pha                                    ;since reset, acc can be destroyed.
                lda          rreset
                pha
                jmp          gorom
*
rreset          dw           $fa61
fix45           sta          intareg                   ;preserve the acc
                lda          old45
                sta          acc
                lda          ramin
                lda          ramin                     ;switch ram in for write & read
                lda          afbank
                jmp          irqxit0
*
*
xxx             equ          *
stypfx          sty          newpfxptr                 ; fix AppleTalk PFI bug
                sty          pfixptr
                rts
stapfx          sta          newpfxptr
                sta          pfixptr
                rts
*fil equ $fffa-xxx
* ds fil,0
*
                dw           nmi
                dw           lreset
                dw           lanirq

; ####################################################################################################
; #   END OF FILE:  ROM
; #   LINES      :  63
; #   CHARACTERS :  2440
; #   Formatter  :  Assembly Language Reformatter 1.0.2 (07 January 1998)
; #   Author     :  David T. Craig -- 71533.606@compuserve.com -- Santa Fe, New Mexico USA
; ####################################################################################################
