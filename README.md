# ibmi-xmas-card

A German Christmas card for IBM i 5250 screens: 27x132, in green, red and white.
Type a name, press Enter, and the card is made out to that person.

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
```

F3 or F12 ends the program.
