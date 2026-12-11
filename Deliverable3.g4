grammar Deliverable3;

// Starting rule
program
    : statement? (NEWLINE statement)* trailingNewline? EOF
    ;

// Statements
statement
    : simpleStatement
    | conditionalStatement
    | whileStatement
    | forStatement
    ;

// Conditional statements
conditionalStatement
    : IF expression COLON block
      (NEWLINE ELIF expression COLON block)*
      (NEWLINE ELSE COLON block)?
    ;

// While loops
whileStatement
    : WHILE expression COLON block
    ;

// For loops
forStatement
    : FOR NAME IN expression COLON block
    ;

// Nested structures
// Newline tokens include the indentation of the next line.
// Each block requires one additional tab or four spaces.
// Eight indentation levels are supported without external lexer code.
block
    : (NEWLINE1 statement1)+
    ;

// Indentation level 1
statement1
    : simpleStatement
    | conditionalStatement1
    | whileStatement1
    | forStatement1
    ;

conditionalStatement1
    : IF expression COLON block1
      (NEWLINE1 ELIF expression COLON block1)*
      (NEWLINE1 ELSE COLON block1)?
    ;

whileStatement1
    : WHILE expression COLON block1
    ;

forStatement1
    : FOR NAME IN expression COLON block1
    ;

block1
    : (NEWLINE2 statement2)+
    ;

// Indentation level 2
statement2
    : simpleStatement
    | conditionalStatement2
    | whileStatement2
    | forStatement2
    ;

conditionalStatement2
    : IF expression COLON block2
      (NEWLINE2 ELIF expression COLON block2)*
      (NEWLINE2 ELSE COLON block2)?
    ;

whileStatement2
    : WHILE expression COLON block2
    ;

forStatement2
    : FOR NAME IN expression COLON block2
    ;

block2
    : (NEWLINE3 statement3)+
    ;

// Indentation level 3
statement3
    : simpleStatement
    | conditionalStatement3
    | whileStatement3
    | forStatement3
    ;

conditionalStatement3
    : IF expression COLON block3
      (NEWLINE3 ELIF expression COLON block3)*
      (NEWLINE3 ELSE COLON block3)?
    ;

whileStatement3
    : WHILE expression COLON block3
    ;

forStatement3
    : FOR NAME IN expression COLON block3
    ;

block3
    : (NEWLINE4 statement4)+
    ;

// Indentation level 4
statement4
    : simpleStatement
    | conditionalStatement4
    | whileStatement4
    | forStatement4
    ;

conditionalStatement4
    : IF expression COLON block4
      (NEWLINE4 ELIF expression COLON block4)*
      (NEWLINE4 ELSE COLON block4)?
    ;

whileStatement4
    : WHILE expression COLON block4
    ;

forStatement4
    : FOR NAME IN expression COLON block4
    ;

block4
    : (NEWLINE5 statement5)+
    ;

// Indentation level 5
statement5
    : simpleStatement
    | conditionalStatement5
    | whileStatement5
    | forStatement5
    ;

conditionalStatement5
    : IF expression COLON block5
      (NEWLINE5 ELIF expression COLON block5)*
      (NEWLINE5 ELSE COLON block5)?
    ;

whileStatement5
    : WHILE expression COLON block5
    ;

forStatement5
    : FOR NAME IN expression COLON block5
    ;

block5
    : (NEWLINE6 statement6)+
    ;

// Indentation level 6
statement6
    : simpleStatement
    | conditionalStatement6
    | whileStatement6
    | forStatement6
    ;

conditionalStatement6
    : IF expression COLON block6
      (NEWLINE6 ELIF expression COLON block6)*
      (NEWLINE6 ELSE COLON block6)?
    ;

whileStatement6
    : WHILE expression COLON block6
    ;

forStatement6
    : FOR NAME IN expression COLON block6
    ;

block6
    : (NEWLINE7 statement7)+
    ;

// Indentation level 7
statement7
    : simpleStatement
    | conditionalStatement7
    | whileStatement7
    | forStatement7
    ;

conditionalStatement7
    : IF expression COLON block7
      (NEWLINE7 ELIF expression COLON block7)*
      (NEWLINE7 ELSE COLON block7)?
    ;

whileStatement7
    : WHILE expression COLON block7
    ;

forStatement7
    : FOR NAME IN expression COLON block7
    ;

block7
    : (NEWLINE8 statement8)+
    ;

// Maximum indentation level
statement8
    : simpleStatement
    ;

// Allow a final newline or trailing blank/comment-only lines
trailingNewline
    : NEWLINE | NEWLINE1 | NEWLINE2 | NEWLINE3 | NEWLINE4
    | NEWLINE5 | NEWLINE6 | NEWLINE7 | NEWLINE8 | INVALID_INDENT
    ;

// Simple statements
simpleStatement
    : assignment
    | stringStatement
    | PASS
    ;

// Assignment statements
assignment
    : NAME assignmentOperator expression
    ;

assignmentOperator
    : ASSIGN
    | ADD_ASSIGN
    | SUB_ASSIGN
    | MUL_ASSIGN
    | DIV_ASSIGN
    ;

// Standalone strings (including triple-quoted comment-like strings)
stringStatement
    : STRING
    | MULTILINE_STRING
    ;

// Expressions
expression
    : orExpression
    ;

orExpression
    : andExpression (OR andExpression)*
    ;

andExpression
    : notExpression (AND notExpression)*
    ;

notExpression
    : NOT notExpression
    | comparisonExpression
    ;

comparisonExpression
    : additiveExpression
      ((LT | LE | GT | GE | EQ | NE) additiveExpression)*
    ;

additiveExpression
    : multiplicativeExpression
      ((ADD | SUB) multiplicativeExpression)*
    ;

multiplicativeExpression
    : unaryExpression
      ((MUL | DIV | MOD) unaryExpression)*
    ;

unaryExpression
    : ADD unaryExpression
    | SUB unaryExpression
    | primaryExpression
    ;

primaryExpression
    : NUMBER
    | STRING
    | MULTILINE_STRING
    | BOOLEAN
    | NAME
    | listLiteral
    | rangeExpression
    | LPAREN expression RPAREN
    ;

// Lists
listLiteral
    : LBRACKET (expression (COMMA expression)* COMMA?)? RBRACKET
    ;

// Range function (one, two, or three arguments)
rangeExpression
    : RANGE LPAREN expression (COMMA expression (COMMA expression)?)? COMMA? RPAREN
    ;

// Keywords
IF      : 'if';
ELIF    : 'elif';
ELSE    : 'else';
AND     : 'and';
OR      : 'or';
NOT     : 'not';
WHILE   : 'while';
FOR     : 'for';
IN      : 'in';
RANGE   : 'range';
PASS    : 'pass';

BOOLEAN : 'True' | 'False';

// Assignment operators
ADD_ASSIGN : '+=';
SUB_ASSIGN : '-=';
MUL_ASSIGN : '*=';
DIV_ASSIGN : '/=';
ASSIGN     : '=';

// Comparison operators
EQ : '==';
NE : '!=';
LE : '<=';
GE : '>=';
LT : '<';
GT : '>';

// Arithmetic operators
ADD : '+';
SUB : '-';
MUL : '*';
DIV : '/';
MOD : '%';

// Symbols
COLON    : ':';
LPAREN   : '(';
RPAREN   : ')';
LBRACKET : '[';
RBRACKET : ']';
COMMA    : ',';

// Numbers
NUMBER
    : DIGIT+ ('.' DIGIT+)?
    ;


// Strings
STRING
    : '"' (ESCAPE | ~["\\\r\n])* '"'
    | '\'' (ESCAPE | ~['\\\r\n])* '\''
    ;

// Triple-quoted strings (often used as multiline comments)
MULTILINE_STRING
    : '\'\'\'' .*? '\'\'\''
    | '"""' .*? '"""'
    ;

// Variable names
NAME
    : LETTER (LETTER | DIGIT | '_')*
    ;

// Newlines and indentation
// Blank lines and comment-only lines do not change the block structure.

NEWLINE8
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT
    ;


NEWLINE7
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT
    ;


NEWLINE6
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT
    ;


NEWLINE5
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT
    ;


NEWLINE4
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT INDENT_UNIT
    ;


NEWLINE3
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT INDENT_UNIT
    ;


NEWLINE2
    : BLANK_LINE* LINE_BREAK INDENT_UNIT INDENT_UNIT
    ;


NEWLINE1
    : BLANK_LINE* LINE_BREAK INDENT_UNIT
    ;


NEWLINE
    : BLANK_LINE* LINE_BREAK
    ;

// Reject unsupported indentation before a statement
INVALID_INDENT
    : BLANK_LINE* LINE_BREAK [ \t]+
    ;

// Comments
COMMENT
    : '#' ~[\r\n]* -> skip
    ;

// Fragments
fragment DIGIT
    : [0-9]
    ;

fragment LETTER
    : [a-zA-Z_]
    ;

fragment ESCAPE
    : '\\' ~[\r\n]
    ;

fragment LINE_BREAK
    : '\r'? '\n'
    ;

fragment INDENT_UNIT
    : '\t' | '    '
    ;

fragment BLANK_LINE
    : LINE_BREAK [ \t]* ('#' ~[\r\n]*)?
    ;

// Ignore spaces and tabs within statements.
// The first physical line should start without indentation.
WS
    : [ \t]+ -> skip
    ;

