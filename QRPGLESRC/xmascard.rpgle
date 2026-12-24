**free
///
// XMASCARD - 5250 Christmas card
//
// Shows the card and makes it out to the name entered.
// Build: QCLSRC/xmasbuild.clle
//
// @version 1.0
// @date    2026-12-24
///
ctl-opt dftactgrp(*no) actgrp(*new);

dcl-f xmascard workstn indds(keys);

dcl-ds keys len(99) qualified;
  exit   ind pos(3);
  cancel ind pos(12);
end-ds;

dcl-c #GIFT ' Dein Geschenk liegt unterm Baum.';

dow not (keys.exit or keys.cancel);
  exfmt card;
  if name <> *blanks;
    msg = 'Frohe Weihnachten, ' + %trim(name) + '!' + #GIFT;
  else;
    msg = *blanks;
  endif;
enddo;

*inlr = *on;
