**free
///
// XMASCHAMP - 5250 holiday card for IBM Champions
//
// Shows the card and greets the Champion by name.
// Build: QCLSRC/xmasbuild.clle
//
// @version 1.0
// @date    2026-12-25
///
ctl-opt dftactgrp(*no) actgrp(*new);

dcl-f xmaschamp workstn indds(keys);

dcl-ds keys len(99) qualified;
  exit   ind pos(3);
  cancel ind pos(12);
end-ds;

dcl-c #THANKS '! Thank you for everything you shared in 2026. +
               See you in 2027!';
dcl-c #NO_NAME 'Even Champions need a name - please type yours.';

dow not (keys.exit or keys.cancel);
  exfmt card;
  if name <> *blanks;
    msg = 'Happy Holidays, ' + %trim(name) + #THANKS;
  else;
    msg = #NO_NAME;
  endif;
enddo;

*inlr = *on;
