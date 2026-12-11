; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 0x123:=
;^^ source.ahk > meta.number.integer.hexadecimal.ahk > constant.numeric.base.ahk
;  ^^^ source.ahk > meta.number.integer.hexadecimal.ahk > constant.numeric.value.ahk
;     ^^ invalid.illegal.assignment.ahk

 0xINVALID :=
;^^ source.ahk > meta.number.integer.hexadecimal.ahk > constant.numeric.base.ahk
;  ^^^^^^^ source.ahk > meta.number.integer.hexadecimal.ahk > invalid.illegal.digit.ahk
;          ^^ invalid.illegal.assignment.ahk

 1., 1.1, 1.1e1, 1.1E-1, 1.e1, 1.e-1, 1e1, 1e-1 :=
;^ meta.number.float.decimal.ahk constant.numeric.value.ahk
; ^ meta.number.float.decimal.ahk constant.numeric.value.ahk punctuation.separator.decimal.ahk
;    ^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;     ^ meta.number.float.decimal.ahk constant.numeric.value.ahk punctuation.separator.decimal.ahk
;      ^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;         ^^^^^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;                ^^^^^^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;                        ^^^^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;                              ^^^^^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;                                     ^^^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;                                          ^^^^ meta.number.float.decimal.ahk constant.numeric.value.ahk
;                                               ^^ invalid.illegal.assignment.ahk

 123 :=
;^^^ meta.number.integer.decimal.ahk constant.numeric.value.ahk
;    ^^ invalid.illegal.assignment.ahk
