# SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 ; line comment
# <- source.ahk - comment.line.ahk
#^ source.ahk > comment.line.ahk > punctuation.definition.comment.line.ahk
#^^^^^^^^^^^^^ source.ahk > comment.line.ahk

 not; line comment
#^^^^^^^^^^^^^^^^^ source.ahk - comment.line.ahk

 /*
# <- source.ahk - comment.block.ahk
#^^ source.ahk > comment.block.ahk > punctuation.definition.comment.block.ahk

 this is comment block /*/this is comment block
#                      ^^^ source.ahk > comment.block.ahk - punctuation.definition.comment.block.ahk
#^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk comment.block.ahk

 */ this is not an comment
#^^ source.ahk > comment.block.ahk > punctuation.definition.comment.block.ahk
#  ^^^^^^^^^^^^^^^^^^^^^^^ source.ahk - comment
