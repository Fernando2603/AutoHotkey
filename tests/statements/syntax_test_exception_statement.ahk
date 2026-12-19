; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 try call() ; comment
;^^^^^^^^^^ source.ahk > meta.exception.try.ahk
;^^^ source.ahk >> keyword.control.exception.try.ahk

 try {}
;^^^^^^ source.ahk > meta.exception.try.ahk
;^^^ source.ahk >> keyword.control.exception.try.ahk
;    ^^ source.ahk >> meta.block.ahk
;    ^ source.ahk >>> punctuation.section.block.begin.ahk
;     ^ source.ahk >>> punctuation.section.block.end.ahk
 catch Error, CustomError as err {}
;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.exception.catch.ahk
;^^^^^ source.ahk >> keyword.control.exception.catch.ahk
;      ^^^^^ source.ahk >> support.class.exception.ahk
;           ^ source.ahk >> punctuation.separator.sequence.ahk
;             ^^^^^^^^^^^ source.ahk >> support.class.ahk
;                         ^^ source.ahk >> keyword.control.exception.catch.as.ahk
;                            ^^^ source.ahk >> variable.other.ahk
;                                ^^ source.ahk >> meta.block.ahk
;                                ^ source.ahk >>> punctuation.section.block.begin.ahk
;                                 ^ source.ahk >>> punctuation.section.block.end.ahk
 else {} ; NOTE: this is meta.conditional since it better to reduce invalid scope
;^^^^^^^ source.ahk > meta.conditional.ahk
;^^^^ source.ahk >> keyword.control.conditional.else.ahk
;     ^^ source.ahk >> meta.block.ahk
;     ^ source.ahk >>> punctuation.section.block.begin.ahk
;      ^ source.ahk >>> punctuation.section.block.end.ahk
 finally {}
;^^^^^^^^^^ source.ahk > meta.exception.finally.ahk
;^^^^^^^ source.ahk >> keyword.control.exception.finally.ahk
;        ^^ source.ahk >> meta.block.ahk
;        ^ source.ahk >>> punctuation.section.block.begin.ahk
;         ^ source.ahk >>> punctuation.section.block.end.ahk
