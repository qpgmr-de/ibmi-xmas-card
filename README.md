# ibmi-xmas-card

Holiday cards for IBM i 5250 screens (27x132). Type a name, press Enter, and
the card is made out to that person.

| Program     | Card                                    |
|-------------|-----------------------------------------|
| `XMASCARD`  | German Christmas card                   |
| `XMASCHAMP` | English holiday card for IBM Champions  |

## XMASCARD

```text
       *                                   *                 *                                  .                          .
                          *
             .          * * *            *                              #####  ####    ###   #   #  #####
                          *                               *             #      #   #  #   #  #   #  #               .
     .                  * o *                                           ####   ####   #   #  #####  ####
                      * * * o *             *                    *      #      #  #   #   #  #   #  #                       .
           .        * o * * * o *                                       #      #   #   ###   #   #  #####
                      * * * * *         .            .                                   .                      .
                    * * o * * * *                   #   #  #####  ###  #   #  #   #   ###    ####  #   #  #####  #####  #   #
   .              * * * * * o * * *                 #   #  #       #   #   #  ##  #  #   #  #      #   #    #    #      ##  #
                * o * * * * * o * * *        *      # # #  ####    #   #####  # # #  #####  #      #####    #    ####   # # #
        *           * * * * o * *                   ## ##  #       #   #   #  #  ##  #   #  #      #   #    #    #      #  ##
                  * * * * * * * * *       .         #   #  #####  ###  #   #  #   #  #   #   ####  #   #    #    #####  #   #
  .             * * o * * * o * * * *                      .                                                            *
              * * * * * * * * * o * * *        *                       und einen guten Rutsch ins Jahr 2027!
      .         * * * * o * * * * * *                 .                                                              .
              * o * * * * * * o * * * *                    Möge das neue Jahr ohne MSGW beginnen, jeder Job normal enden
  *         * * * * * o * * * * * * o * *      *                 und QSYSOPR nur gute Nachrichten für dich haben.
          * * o * * * * * * o * * * * * * *                .                                                             *
    .      .-+-.        #####      .--+--.      *                             Herzliche Grüße, Daniel
           I_I_I        #####      I__I__I              *                                                         .
 __________________________________________________________________________________________________________________________________

 Für wen ist die Karte?   ____________________

 Eingabe=Karte ausstellen   F3=Verlassen   F12=Abbrechen

```

## XMASCHAMP

```text
       *
                       *                                          ==========   ============    ======      ======             *
                     * * *                 *                      ==========   =============   =======    =======
         .             *                                             ====         ===   ===       =====  =====
                     * o *                               *           ====         ========        ============
                   * * * o *                                         ====         ========        === ==== ===           .
                 * o * * * o *                                       ====         ===   ===       ===  ==  ===
                   * * * * *                                      ==========   =============   ======  ==  ======    .
     *           * * o * * * *                     *              ==========   ============    ======      ======
               * * * * * o * * *
             * o * * * * * o * * *                       ####  #   #   ###   #   #  ####   ###   ###   #   #   ####
                 * * * * o * *                          #      #   #  #   #  ## ##  #   #   #   #   #  ##  #  #
               * * * * * * * * *             *          #      #####  #####  # # #  ####    #   #   #  # # #   ###
             * * o * * * o * * * *                      #      #   #  #   #  #   #  #       #   #   #  #  ##      #
           * * * * * * * * * o * * *                     ####  #   #  #   #  #   #  #      ###   ###   #   #  ####
    *        * * * * o * * * * * *
           * o * * * * * * o * * * *                                   Happy Holidays and a great year 2027!                 *
         * * * * * o * * * * * * o * *         .                     To all IBM Champions, to Libby Ingrassia
       * * o * * * * * * o * * * * * * *                   and to the IBM Champions Team: thank you for this community.
                     #####                    *
                     #####                                                      Best wishes, Daniel
 __________________________________________________________________________________________________________________________________

 Your name, Champion:   ____________________

 Enter=Open your card   F3=Exit   F12=Cancel

```

The logo is a text drawing, not an official IBM logo. IBM is a trademark of
International Business Machines Corporation.

## Install

```sh
git clone https://github.com/qpgmr-de/ibmi-xmas-card.git
cd ibmi-xmas-card
system "CRTBNDCL PGM(MYLIB/XMASBUILD) SRCSTMF('QCLSRC/xmasbuild.clle')"
system "CALL PGM(MYLIB/XMASBUILD) PARM(MYLIB)"
```

## Run

With `MYLIB` in the library list, in a 5250 session that supports 27x132:

```
CALL XMASCARD
CALL XMASCHAMP
```

F3 or F12 ends each program.
