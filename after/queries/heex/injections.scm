; extends

; Colocated hooks contain JavaScript object literals whose braces are parsed
; as HEEx expressions. Capture the complete tag so those child nodes are
; included in the JavaScript injection.
((tag
  (start_tag
    (tag_name) @_tag_name)
  (end_tag)) @injection.content
  (#eq? @_tag_name "script")
  (#offset! @injection.content 1 0 0 -9)
  (#set! injection.language "javascript")
  (#set! injection.include-children)
  (#set! injection.combined))
