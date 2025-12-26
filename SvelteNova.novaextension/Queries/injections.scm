; Match script tags with a lang attribute
(script_element
	(start_tag
		(attribute
			(attribute_name) @_attr_name
			(#eq? @_attr_name "lang")
			(quoted_attribute_value
				(attribute_value) @injection.language
			)
		)
	)
	(raw_text) @injection.content
)

; Match script tags without a lang attribute
(script_element
	(start_tag
		(attribute
			(attribute_name) @_attr_name
		)*
	)
	(raw_text) @injection.content
	(#not-any-of? @_attr_name "lang")
	(#set! injection.language "javascript")
)

; Mark everything as typescript because it's
; a more generic superset of javascript
; Not sure if it's possible to somehow refer to the
; script's language attribute here.
((svelte_raw_text) @injection.content
	(#set! injection.language "ts")
)

; Match <style lang="language"> as the specified language
(style_element
	(start_tag
		(attribute
			(attribute_name) @_attr_name
			(#eq? @_attr_name "lang")
			(quoted_attribute_value
				(attribute_value) @injection.language
			)
		)
	)
	(raw_text) @injection.content
)

; Match <style> tags without a lang attribute as CSS
(style_element
	(start_tag
		(attribute
			(attribute_name) @_attr_name
		)*
	)
	(raw_text) @injection.content
	(#not-any-of? @_attr_name "lang")
	(#set! injection.language "css")
)

; Match inline style="" attributes as CSS
((attribute
	(attribute_name) @_attr_name
	(quoted_attribute_value
		(attribute_value) @injection.content
	))
	(#eq? @_attr_name "style")
	(#set! injection.language "css")
)