; =============================================================================
; Svelte Syntax Highlighting for Nova
; =============================================================================

; -----------------------------------------------------------------------------
; Comments
; -----------------------------------------------------------------------------
(comment) @comment

; -----------------------------------------------------------------------------
; DOCTYPE
; -----------------------------------------------------------------------------
(doctype) @processing

; -----------------------------------------------------------------------------
; HTML Entities
; -----------------------------------------------------------------------------
(entity) @value.entity

; -----------------------------------------------------------------------------
; Tag Names
; -----------------------------------------------------------------------------

; Regular HTML tags (lowercase)
((tag_name) @tag.name
  (#not-match? @tag.name "^[A-Z]"))

; Svelte components (uppercase) - styled same as tags
((tag_name) @tag.name
  (#match? @tag.name "^[A-Z]"))

; -----------------------------------------------------------------------------
; Tag Brackets
; -----------------------------------------------------------------------------
[
  "<"
  ">"
  "</"
  "/>"
  "<!"
] @tag.bracket

; -----------------------------------------------------------------------------
; Attributes
; -----------------------------------------------------------------------------

; Special handling for href/src attributes (link values)
((attribute
  (attribute_name) @_attr
  (quoted_attribute_value
    (attribute_value) @tag.attribute.value.link))
  (#match? @_attr "^(href|src)$"))

((attribute
  (attribute_name) @_attr
  (attribute_value) @tag.attribute.value.link)
  (#match? @_attr "^(href|src)$"))

; Standard attributes (not href/src)
((attribute
  (attribute_name) @tag.attribute.name)
  (#not-match? @tag.attribute.name "^(href|src)$"))

; href/src attribute names
((attribute
  (attribute_name) @tag.attribute.name)
  (#match? @tag.attribute.name "^(href|src)$"))

; Equals sign
(attribute "=" @tag.attribute.operator)

; Unquoted attribute values (not href/src)
((attribute
  (attribute_name) @_attr
  (attribute_value) @tag.attribute.value)
  (#not-match? @_attr "^(href|src)$"))

; Quoted attribute values - the quotes and content
(quoted_attribute_value
  ["\"" "'"] @string.delimiter)

(quoted_attribute_value
  (attribute_value) @tag.attribute.value)

; -----------------------------------------------------------------------------
; Svelte Attribute Directives
; -----------------------------------------------------------------------------

; Directive prefix (on, class, style, bind, use, transition, in, out, animate, let)
(attribute_directive) @keyword.modifier

; Pipe delimiter for modifiers
"|" @keyword.operator

; Event modifiers (preventDefault, stopPropagation, capture, once, passive, etc.)
(attribute_modifier) @identifier.decorator

; -----------------------------------------------------------------------------
; Svelte Block Sigils and Keywords
; -----------------------------------------------------------------------------

; Block sigils: #, :, /
[
  "#"
  ":"
  "/"
] @keyword.operator

; Expression sigil: @
"@" @keyword.operator

; Block start keywords: if, each, await, key, snippet
(block_start_tag
  tag: _ @keyword.condition)

; Mid-block keywords: else, else if, then, catch
(block_tag
  tag: _ @keyword.condition)

; Block end keywords
(block_end_tag
  tag: _ @keyword.condition)

; Expression tag keywords: html, const, debug, render
(expression_tag
  tag: _ @keyword)

; The "as" keyword in each blocks
(each_start "as" @keyword.modifier)

; -----------------------------------------------------------------------------
; Svelte Expression Brackets
; -----------------------------------------------------------------------------
[
  "{"
  "}"
] @tag.framework.bracket

; Parentheses in snippets
[
  "("
  ")"
] @bracket

; -----------------------------------------------------------------------------
; Snippets
; -----------------------------------------------------------------------------
(snippet_name) @identifier.function

; -----------------------------------------------------------------------------
; Errors
; -----------------------------------------------------------------------------
(erroneous_end_tag_name) @invalid
