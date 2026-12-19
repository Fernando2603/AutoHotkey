; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

a := 1
; <- variable.other.readwrite.ahk - meta.path.ahk

 this
;^^^^ source.ahk > variable.language.this.ahk

 this.property
;^^^^ source.ahk > meta.path.ahk > variable.language.this.ahk
; comment without path
; <- source.ahk - meta.path.ahk

 super
;^^^^^ source.ahk > variable.language.super.ahk

 super.property ; comment
;^^^^^ source.ahk > meta.path.ahk > variable.language.super.ahk
.p2 ; comment
; <- source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
;^^ source.ahk > meta.path.ahk > variable.other.readwrite.ahk
;   ^^^^^^^^^ source.ahk - meta.path.ahk

 static
;^^^^^ source.ahk > storage.modifier.access.static.ahk

 global
;^^^^^^ source.ahk > storage.modifier.access.global.ahk

 local
;^^^^^ source.ahk > storage.modifier.access.local.ahk

a.b.1?.?2
; <- source.ahk > meta.path.ahk > variable.other.readwrite.ahk
;^ source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
; ^ source.ahk > meta.path.ahk > variable.other.readwrite.ahk
;  ^ source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
;   ^ source.ahk > meta.path.ahk > variable.other.readwrite.ahk
;    ^ source.ahk > meta.path.ahk > storage.modifier.optional.ahk
;      ^ source.ahk - storage.modifier.optional.ahk

a .b .c
; <- source.ahk > meta.path.ahk > variable.other.readwrite.ahk
; ^ source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
;  ^ source.ahk > meta.path.ahk > variable.other.readwrite.ahk
;    ^ source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
;     ^ source.ahk > meta.path.ahk > variable.other.readwrite.ahk

a?a
;^ source.ahk - storage.modifier.optional.ahk

a()?
; <- source.ahk > meta.function-call.identifier.ahk > variable.function.ahk
;^^ source.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments
;  ^ source.ahk > storage.modifier.optional.ahk

a[]?
; <- source.ahk > variable.other.readwrite.ahk
;^ source.ahk > meta.brackets.ahk > punctuation.section.brackets.begin.ahk
; ^ source.ahk > meta.brackets.ahk > punctuation.section.brackets.end.ahk
;  ^ source.ahk > storage.modifier.optional.ahk

a?()
; <- source,ahk > variable.other.readwrite.ahk
;^ source.ahk - storage.modifier.optional.ahk
; ^^ source.ahk - meta.function-call

a?[]
; <- source.ahk > variable.other.readwrite.ahk
;^ source.ahk - storage.modifier.optional.ahk
; ^ source.ahk - meta.brackets.ahk
;  ^ source.ahk - meta.brackets.ahk

a.%b%?.c
; ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > punctuation.section.interpolation.begin.ahk
;  ^ source.ahk meta.path.ahk meta.interpolation.ahk variable.other.readwrite.ahk
;   ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > punctuation.section.interpolation.end.ahk
;    ^ source.ahk > meta.path.ahk > storage.modifier.optional.ahk

a.b[x].c
;  ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.begin.ahk
;   ^ source.ahk > meta.path.ahk > meta.brackets.ahk > variable.other.readwrite.ahk
;    ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.end.ahk

a.b(x).c
; ^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk
;  ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.begin.ahk
;   ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > variable.other.readwrite.ahk
;    ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.end.ahk

a.%b%[x].c
; ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > punctuation.section.interpolation.begin.ahk
;  ^ source.ahk meta.path.ahk meta.interpolation.ahk variable.other.readwrite.ahk
;   ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > punctuation.section.interpolation.end.ahk
;    ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.begin.ahk
;     ^ source.ahk > meta.path.ahk > meta.brackets.ahk > variable.other.readwrite.ahk
;      ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.end.ahk

a.b(x)[c].d
; ^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk
;  ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.begin.ahk
;   ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > variable.other.readwrite.ahk
;    ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.end.ahk
;     ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.begin.ahk
;      ^ source.ahk > meta.path.ahk > meta.brackets.ahk > variable.other.readwrite.ahk
;       ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.end.ahk

a.%b%(x)[c].d
; ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > punctuation.section.interpolation.begin.ahk
;  ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > variable.other.readwrite.ahk
;   ^ source.ahk > meta.path.ahk > meta.interpolation.ahk > punctuation.section.interpolation.end.ahk
;    ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.begin.ahk
;     ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > variable.other.readwrite.ahk
;      ^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.end.ahk
;       ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.begin.ahk
;        ^ source.ahk > meta.path.ahk > meta.brackets.ahk > variable.other.readwrite.ahk
;         ^ source.ahk > meta.path.ahk > meta.brackets.ahk > punctuation.section.brackets.end.ahk

 Array()
;^^^^^ source.ahk > meta.function-call.identifier.ahk > support.class.builtin.ahk

 Error()
;^^^^^ source.ahk > meta.function-call.identifier.ahk > support.class.exception.ahk

 Pause()
;^^^^^ source.ahk > meta.function-call.identifier.ahk > support.function.builtin.ahk

 A_Tab()
;^^^^^ source.ahk > meta.function-call.identifier.ahk > support.variable.builtin.ahk > invalid.illegal.call.ahk

a.Array()
; ^^^^^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk - support

a.Error()
; ^^^^^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk - support

a.Pause()
; ^^^^^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk - support

a.A_Tab()
; ^^^^^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk - support

x?
; <- source.ahk > meta.path.ahk > variable.other.readwrite.ahk
;^ source.ahk > meta.path.ahk > storage.modifier.optional.ahk
.1()? ; comment
; <- source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
;^ source.ahk > meta.path.ahk > meta.function-call.identifier.ahk > variable.function.ahk
; ^^ source.ahk > meta.path.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments
;   ^ source.ahk > meta.path.ahk > storage.modifier.optional.ahk
.123
; <- source.ahk > meta.path.ahk > punctuation.accessor.dot.ahk
;^^^ source.ahk > meta.path.ahk > variable.other.readwrite.ahk
