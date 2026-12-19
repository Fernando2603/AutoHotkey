; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 label: ; comment
;^^^^^ source.ahk > entity.name.label.ahk
;     ^ source.ahk > puncutation.separator.label.ahk

goto label
;    ^^^^^ source.ahk >> entity.name.label.ahk

break label
;     ^^^^^ source.ahk >> entity.name.label.ahk

continue label
;        ^^^^^ source.ahk >> entity.name.label.ahk
