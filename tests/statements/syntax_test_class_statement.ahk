; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 class ClassName extends BaseClassName
;^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk
;^^^^^ source.ahk >> keyword.declaration.class.ahk
;      ^^^^^^^^^ source.ahk >> entity.name.class.ahk
;                ^^^^^^^ source.ahk >> storage.modifier.extends.ahk
;                        ^^^^^^^^^^^^^ source.ahk >> entity.other.inherited-class.ahk
{
; <- source.ahk > meta.class.ahk > meta.block.ahk > punctuation.section.block.begin.ahk

  InstanceVar := Expression
; ^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk
; ^^^^^^^^^^^ source.ahk >>> variable.other.readwrite.ahk
;             ^^ source.ahk >>> keyword.operator.assignment.ahk
;                ^^^^^^^^^^ source.ahk >>> variable.other.readwrite.ahk

  static ClassVar := Expression
; ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk
; ^^^^^^ source.ahk >>> storage.modifier.access.static.ahk
;        ^^^^^^^^ source.ahk >>> variable.other.readwrite.ahk
;                 ^^ source.ahk >>> keyword.operator.assignment.ahk
;                    ^^^^^^^^^^ source.ahk >>> variable.other.readwrite.ahk

  class NestedClass
; ^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.class.ahk
; ^^^^^ source.ahk >>>> keyword.declaration.class.ahk
;       ^^^^^^^^^^^ source.ahk >>>> entity.name.class.ahk
  {
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.class.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
  }
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.class.ahk > meta.block.ahk > punctuation.section.block.end.ahk

  Method()
; ^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.function
; ^^^^^^ source.ahk >>>> entity.name.function.ahk
;       ^^ source.ahk >>>> punctuation.section.parameters
  {
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.function.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
  }
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.function.ahk > meta.block.ahk > punctuation.section.block.end.ahk

  static Method()
; ^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk
; ^^^^^^ source.ahk >>> storage.modifier.access.static.ahk
;        ^^^^^^ source.ahk >>> meta.function.ahk > entity.name.function.ahk
;              ^^ source.ahk >>> meta.function.parameters.ahk > punctuation.section.parameters
  {
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.function.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
  }
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.function.ahk > meta.block.ahk > punctuation.section.block.end.ahk

  Property[Parameters]
; ^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk
; ^^^^^^^^ source.ahk >>> meta.property.ahk > entity.name.property.ahk
;         ^^^^^^^^^^^^ source.ahk >>> meta.property.parameters.ahk
;         ^ source.ahk >>>> punctuation.section.parameters.begin.ahk
;          ^^^^^^^^^^ source.ahk >>>> variable.parameter.ahk
;                    ^ source.ahk >>>> punctuation.section.parameters.end.ahk
  {
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > punctuation.section.block.begin.ahk

    get
;   ^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > storage.type.accessor.get.ahk
    {
;   ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
      return this.property
    }
;   ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.end.ahk

    set
;   ^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > storage.type.accessor.set.ahk
    {
;   ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
      this.property := true
    }
;   ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > meta.block.ahk > punctuation.section.block.end.ahk
  }
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > punctuation.section.block.end.ahk

  ShortProperty
; ^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > entity.name.property.ahk
  {
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > punctuation.section.block.begin.ahk

    get => this.property
;   ^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk
;   ^^^ source.ahk >>>>> storage.type.accessor.get.ahk
;       ^^ source.ahk >>>>> keyword.declaration.function.arrow.ahk

    set => this.property := true
;   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk
;   ^^^ source.ahk >>>>> storage.type.accessor.set.ahk
;       ^^ source.ahk >>>>> keyword.declaration.function.arrow.ahk
  }
; ^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk > meta.block.ahk > punctuation.section.block.end.ahk

  ShorterProperty[Parameters] => true
; ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk
; ^^^^^^^^^^^^^^^ source.ahk >>> meta.property.ahk > entity.name.property.ahk
;                ^^^^^^^^^^^^ source.ahk >>> meta.property.parameters.ahk
;                ^ source.ahk >>>> punctuation.section.parameters.begin.ahk
;                 ^^^^^^^^^^ source.ahk >>>> variable.parameter.ahk
;                           ^ source.ahk >>>> punctuation.section.parameters.end.ahk
;                             ^^ source.ahk >>>> keyword.declaration.function.arrow.ahk

  ShorterProperty => true
; ^^^^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.class.ahk > meta.block.ahk > meta.property.ahk
; ^^^^^^^^^^^^^^^ source.ahk >>>> entity.name.property.ahk
;                 ^^ source.ahk >>>> keyword.declaration.function.arrow.ahk
}
; <- source.ahk > meta.class.ahk > meta.block.ahk > punctuation.section.block.end.ahk
