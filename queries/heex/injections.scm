; Keep the standard HEEx injections, except that JavaScript and TypeScript
; object literals inside script bodies must not be parsed as Elixir expressions.

(directive
  [
    (partial_expression_value)
    (ending_expression_value)
  ] @injection.content
  (#set! injection.language "elixir")
  (#set! injection.include-children)
  (#set! injection.combined))

((directive
  (expression_value) @injection.content)
  (#set! injection.language "elixir"))

(expression
  (expression_value) @injection.content
  (#outside-script-body? @injection.content)
  (#set! injection.language "elixir"))

((comment) @injection.content
  (#set! injection.language "comment"))

; Colocated hooks use JavaScript unless they declare another extension.
((tag
  (start_tag
    (tag_name) @_tag_name) @_start_tag
  [
    (text)
    (expression)
  ] @injection.content
  (end_tag))
  (#eq? @_tag_name "script")
  (#not-lua-match? @_start_tag "extension%s*=")
  (#set! injection.language "javascript")
  (#set! injection.include-children)
  (#set! injection.combined))

((tag
  (start_tag
    (tag_name) @_tag_name
    (attribute
      (attribute_name) @_attribute_name
      (quoted_attribute_value
        (attribute_value) @_attribute_value)))
  [
    (text)
    (expression)
  ] @injection.content
  (end_tag))
  (#eq? @_tag_name "script")
  (#eq? @_attribute_name "extension")
  (#any-of? @_attribute_value "ts" "typescript")
  (#set! injection.language "typescript")
  (#set! injection.include-children)
  (#set! injection.combined))
