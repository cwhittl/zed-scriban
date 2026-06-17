; Keywords
(if_statement "if" @keyword)
(else_if_clause "else" @keyword)
(else_clause "else" @keyword)
(for_statement "for" @keyword)
(for_statement "in" @keyword)
(while_statement "while" @keyword)
(tablerow_statement "tablerow" @keyword)
(case_statement "case" @keyword)
(when_clause "when" @keyword)
(capture_statement "capture" @keyword)
(func_statement "func" @keyword)
(with_statement "with" @keyword)
(wrap_statement "wrap" @keyword)
(import_statement "import" @keyword)
(readonly_statement "readonly" @keyword)
(ret_statement "ret" @keyword)
(break_statement) @keyword
(continue_statement) @keyword
(end_statement) @keyword
(anonymous_func "do" @keyword)
(include_call "include" @keyword)
(include_call "include_join" @keyword)

; Function names
(func_statement name: (identifier) @function)
(call_expression function: (identifier) @function)
(call_expression function: (member_expression property: (identifier) @function))

; Parameters
(parameter name: (identifier) @variable.parameter)

; Loop variables (for.index, for.first, etc.)
(loop_variable (loop_keyword) @variable.builtin)
(loop_variable property: (identifier) @property)

; Member access
(member_expression property: (identifier) @property)
(optional_member_expression property: (identifier) @property)

; Operators
(pipeline "|" @operator)
(assignment "=" @operator)
(ternary_expression "?" @operator)
(ternary_expression ":" @operator)

; Punctuation
(argument_list "(" @punctuation.bracket ")" @punctuation.bracket)
(parameter_list "(" @punctuation.bracket ")" @punctuation.bracket)
(parenthesized_expression "(" @punctuation.bracket ")" @punctuation.bracket)
(array_literal "[" @punctuation.bracket "]" @punctuation.bracket)
(index_expression "[" @punctuation.bracket "]" @punctuation.bracket)
(object_literal "{" @punctuation.bracket "}" @punctuation.bracket)
(escape_open) @punctuation.bracket
(escape_close) @punctuation.bracket

; Variables
(identifier) @variable
(local_variable) @variable.special
(special_variable) @variable.builtin

; Literals
(number_literal) @number
(boolean_literal) @boolean
(null_literal) @constant.builtin
(string_literal) @string
(verbatim_string) @string
(interpolated_string) @string
(escape_sequence) @string.escape

; Comments
(line_comment) @comment
(block_comment) @comment

; Brackets
(code_open) @punctuation.bracket
(code_close) @punctuation.bracket

; Text outside code blocks
(text) @string.special
