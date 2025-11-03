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