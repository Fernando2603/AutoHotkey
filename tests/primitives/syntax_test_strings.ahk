; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

"double quoted string"
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
;^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk
;                    ^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk

'single quoted string'
; <- source.ahk > meta.string.ahk > string.quoted.single.ahk > punctuation.definition.string.begin.ahk
;^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.string.ahk > string.quoted.single.ahk
;                    ^ source.ahk > meta.string.ahk > string.quoted.single.ahk > punctuation.definition.string.end.ahk

"`t`e`s`t```e`s`c`a`p`e"
;^^^^^^^^^^^^^^^^^^^^^^ source.ahk constant.character.escape.ahk

 "  `' `" ; Comment.
;^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
; ^^^^^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk
;         ^ source.ahk > meta.string.ahk > comment.line.ahk > punctuation.definition.comment.line.ahk
;          ^^^^^^^^^^ source.ahk > meta.string.ahk > comment.line.ahk
 ; Comment.
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk
;^ source.ahk > meta.string.ahk > comment.line.ahk > punctuation.definition.comment.line.ahk
; ^^^^^^^^^^ source.ahk > meta.string.ahk > comment.line.ahk
 ( LTrim Join`r ; Comment.
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk
;^ source.ahk > meta.string.ahk > punctuation.section.continuation.begin.ahk
;  ^^^^^ source.ahk > meta.string.ahk > support.constant.option.continuation.ahk
;        ^^^^^^ source.ahk > meta.string.ahk > support.constant.option.continuation.ahk
;               ^ source.ahk > meta.string.ahk > comment.line.ahk > punctuation.definition.comment.line.ahk
;                ^^^^^^^^^^ source.ahk > meta.string.ahk > comment.line.ahk
     ; This is not a comment; it is literal.
;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk
 ) string" not an string ; is a comment
; <-  source.ahk > meta.string.ahk > string.quoted.double.ahk
;^ source.ahk > meta.string.ahk > punctuation.section.continuation.end.ahk
; ^^^^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk
;        ^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk
;         ^^^^^^^^^^^^^^^ source.ahk - meta.string.ahk
;                        ^ source.ahk > comment.line.ahk > punctuation.definition.comment.line.ahk
;                         ^^^^^^^^^^^^^^ source.ahk > comment.line.ahk

'
; <- source.ahk > meta.string.ahk > string.quoted.single.ahk > punctuation.definition.string.begin.ahk
(
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.begin.ahk
text
; <- source.ahk > meta.string.ahk > string.quoted.single.ahk
)'
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.end.ahk
;^ source.ahk > meta.string.ahk > string.quoted.single.ahk > punctuation.definition.string.end.ahk

"
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
  (
; ^ source.ahk > meta.string.ahk > punctuation.section.continuation.begin.ahk
    indented
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk
    )"
;   ^ source.ahk > meta.string.ahk > punctuation.section.continuation.end.ahk
;    ^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk

"
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
( LTrim Join| RTrim0
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.begin.ahk
; ^^^^^ source.ahk > meta.string.ahk > support.constant.option.continuation.ahk
;       ^^^^^ source.ahk > meta.string.ahk > support.constant.option.continuation.ahk
;             ^^^^^^ source.ahk > meta.string.ahk > support.constant.option.continuation.ahk
body
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk
)"
;^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk

'
(Join`r`n
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.begin.ahk
;^^^^^^^^ source.ahk > meta.string.ahk > support.constant.option.continuation.ahk
x
)'
;^ source.ahk > meta.string.ahk > string.quoted.single.ahk > punctuation.definition.string.end.ahk

"
(
"q" ) ; x `n
; <- source.ahk > meta.string.ahk > string.quoted.double.ahk - punctuation
;^^^^^^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk - punctuation - comment
;         ^^ source.ahk > meta.string.ahk > string.quoted.double.ahk > constant.character.escape.ahk
)"
;^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk

'
(
it's "fine"
; <- source.ahk > meta.string.ahk > string.quoted.single.ahk
;^^^^^^^^^^ source.ahk > meta.string.ahk > string.quoted.single.ahk - punctuation

  last
; <- source.ahk > meta.string.ahk > string.quoted.single.ahk
)'
;^ source.ahk > meta.string.ahk > string.quoted.single.ahk > punctuation.definition.string.end.ahk

"
(
x
)" . "tail"
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.end.ahk
;^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk
; ^^^ source.ahk - meta.string.ahk
;    ^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
;     ^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk
;         ^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk

'
(
)not a string
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.end.ahk > invalid.illegal.unclosed-string.ahk
;^^^^^^^^^^^^ source.ahk - meta.string.ahk

"
(
)not a string
; <- source.ahk > meta.string.ahk > punctuation.section.continuation.end.ahk > invalid.illegal.unclosed-string.ahk
;^^^^^^^^^^^^ source.ahk - meta.string.ahk

; check scope leaking
h := "oops
;    ^ source.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
;     ^^^^ source.ahk > meta.string.ahk > string.quoted.double.ahk

x := 1
; <- source.ahk - meta.string.ahk - string

z := 1
; <- source.ahk - meta.string.ahk - string
