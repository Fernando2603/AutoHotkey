; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 if true ; comment
;^^^^^^^^^^^^^^^^^ source.ahk > meta.conditional.ahk
;^^ source.ahk >> keyword.control.conditional.if.ahk
;   ^^^^ source.ahk >> constant.language.boolean.true.ahk
;        ^^^^^^^^^ source.ahk >> comment.line.ahk
 ; comment
;^^^^^^^^^ source.ahk > meta.conditional.ahk > comment.line.ahk
{
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
}
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.end.ahk

 if function_call(argument) ; comment
;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.conditional.ahk
;   ^^^^^^^^^^^^^^^^^^^^^^^ source.ahk >> meta.function-call
{
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
}
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.end.ahk
 else if condition ; comment
;^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.conditional.ahk
;^^^^ source.ahk >> keyword.control.conditional.else.ahk
;     ^^ source.ahk >> keyword.control.conditional.if.ahk
;        ^^^^^^^^^ source.ahk >> variable.other.readwrite.ahk
{
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
}
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.end.ahk
 else if condition
;^^^^^^^^^^^^^^^^^ source.ahk > meta.conditional.ahk
;^^^^ source.ahk >> keyword.control.conditional.else.ahk
;     ^^ source.ahk >> keyword.control.conditional.if.ahk
;        ^^^^^^^^^ source.ahk >> variable.other.readwrite.ahk
  do_something()
; ^^^^^^^^^^^^ source.ahk - meta-conditional.ahk
 else
;^^^^ source.ahk > meta.conditional.ahk > keyword.control.conditional.else.ahk
{
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
}
; <- source.ahk > meta.conditional.ahk > meta.block.ahk > punctuation.section.block.end.ahk
