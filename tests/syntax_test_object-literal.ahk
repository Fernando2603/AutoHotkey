; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

x := {
;    ^ source.ahk > meta.mapping.ahk > punctuation.section.mapping.begin.ahk
  name: true,
; ^^^^ source.ahk > meta.mapping.key.ahk > meta.string.ahk > string.unquoted.ahk
;     ^ source.ahk > meta.mapping.ahk > punctuation.separator.key-value.ahk
;       ^^^^ source.ahk > meta.mapping.value.ahk > constant.language.boolean.true.ahk
;           ^ source.ahk > meta.mapping.ahk > punctuation.separator.sequence.ahk
  return: false,
; ^^^^^^ source.ahk > meta.mapping.key.ahk > meta.string.ahk > string.unquoted.ahk
;       ^ source.ahk > meta.mapping.ahk > punctuation.separator.key-value.ahk
;         ^^^^^ source.ahk > meta.mapping.value.ahk > constant.language.boolean.false.ahk
;              ^ source.ahk > meta.mapping.ahk > punctuation.separator.sequence.ahk
  nested:
; ^^^^^^ source.ahk > meta.mapping.key.ahk > meta.string.ahk > string.unquoted.ahk
;       ^ source.ahk > meta.mapping.ahk > punctuation.separator.key-value.ahk
  {
; ^ source.ahk > meta.mapping.value.ahk > meta.mapping.ahk > punctuation.section.mapping.begin.ahk
    1: "value"
;   ^^^^^^^^^^ source.ahk > meta.mapping.value.ahk
;   ^ source.ahk >> meta.mapping.key.ahk > meta.string.ahk > string.unquoted.ahk
;    ^ source.ahk >> meta.mapping.ahk > punctuation.separator.key-value.ahk
;      ^^^^^^^ source.ahk >> meta.mapping.value.ahk > meta.string.ahk > string.quoted.double.ahk
  }
; ^ source.ahk > meta.mapping.value.ahk > meta.mapping.ahk > punctuation.section.mapping.end.ahk
}
; <- source.ahk > meta.mapping.ahk > punctuation.section.mapping.end.ahk

x :=
{
; <- source.ahk > meta.mapping.ahk > punctuation.section.mapping.begin.ahk
  this_is_valid_ahk
; ^^^^^^^^^^^^^^^^^ source.ahk > meta.mapping.key.ahk > meta.string.ahk > string.unquoted.ahk
  : ; comment
; ^ source.ahk > meta.mapping.ahk > punctuation.separator.key-value.ahk
;   ^^^^^^^^^ source.ahk > meta.mapping.value.ahk > comment.line.ahk
  true
; ^^^^ source.ahk > meta.mapping.value.ahk > constant.language.boolean.true.ahk
  ,
; ^ source.ahk > meta.mapping.ahk > punctuation.separator.sequence.ahk
}
; <- source.ahk > meta.mapping.ahk > punctuation.section.mapping.end.ahk


{
; <- source.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
}
; <- source.ahk > meta.block.ahk > punctuation.section.block.end.ahk
