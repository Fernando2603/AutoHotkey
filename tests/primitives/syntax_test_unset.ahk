; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 unset Unset UNset UNSet UNSEt UNSET uNSET unSET unsET unseT
;^^^^^ source.ahk constant.language.unset.ahk
;      ^^^^^ source.ahk constant.language.unset.ahk
;            ^^^^^ source.ahk constant.language.unset.ahk
;                  ^^^^^ source.ahk constant.language.unset.ahk
;                        ^^^^^ source.ahk constant.language.unset.ahk
;                              ^^^^^ source.ahk constant.language.unset.ahk
;                                    ^^^^^ source.ahk constant.language.unset.ahk
;                                          ^^^^^ source.ahk constant.language.unset.ahk
;                                                ^^^^^ source.ahk constant.language.unset.ahk
;                                                      ^^^^^ source.ahk constant.language.unset.ahk

unset :=
;     ^^ source.ahk invalid.illegal.assignment.ahk

