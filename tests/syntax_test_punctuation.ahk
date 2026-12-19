; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

{
; <- source.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
  {
; ^ source.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
    {
;   ^ source.ahk > meta.block.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
    }
;   ^ source.ahk > meta.block.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.end.ahk
  }
; ^ source.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.end.ahk
}
; <- source.ahk > meta.block.ahk > punctuation.section.block.end.ahk

(
; <- source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
)
; <- source.ahk > meta.group.ahk > punctuation.section.group.end.ahk

}
; <- source.ahk > invalid.illegal.stray.ahk

)
; <- source.ahk > invalid.illegal.stray.ahk
