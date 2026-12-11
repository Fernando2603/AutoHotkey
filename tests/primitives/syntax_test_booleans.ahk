; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 true True TRue TRUe TRUE tRUE trUE truE
;^^^^ source.ahk > constant.language.boolean.true.ahk
;     ^^^^ source.ahk > constant.language.boolean.true.ahk
;          ^^^^ source.ahk > constant.language.boolean.true.ahk
;               ^^^^ source.ahk > constant.language.boolean.true.ahk
;                    ^^^^ source.ahk > constant.language.boolean.true.ahk
;                         ^^^^ source.ahk > constant.language.boolean.true.ahk
;                              ^^^^ source.ahk > constant.language.boolean.true.ahk
;                                   ^^^^ source.ahk > constant.language.boolean.true.ahk

 false False FAlse FALse FALSe FALSE fALSE faLSE falSE falsE
;^^^^^ source.ahk > constant.language.boolean.false.ahk
;      ^^^^^ source.ahk > constant.language.boolean.false.ahk
;            ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                  ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                        ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                              ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                                    ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                                          ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                                                ^^^^^ source.ahk > constant.language.boolean.false.ahk
;                                                      ^^^^^ source.ahk > constant.language.boolean.false.ahk

true  :=
;     ^^ source.ahk invalid.illegal.assignment.ahk

false :=
;     ^^ source.ahk invalid.illegal.assignment.ahk
