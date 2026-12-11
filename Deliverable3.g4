parser grammar Deliverable3;

// The Python tokenizer in lexer.py supplies the tokens, including indentation.
tokens {
    IF, ELIF, ELSE, WHILE, FOR, IN, RANGE, AND, OR, NOT,
    TRUE, FALSE, NONE, PASS, NAME, NUMBER, STRING,
    ASSIGN, PLUS_ASSIGN, MINUS_ASSIGN, MULT_ASSIGN, DIV_ASSIGN,
    PLUS, MINUS, MULT, DIV, MOD, LT, LE, GT, GE, EQ, NE,
    LPAREN, RPAREN, LBRACK, RBRACK, COMMA, COLON,
    NEWLINE, INDENT, DEDENT
}

program: statement* EOF;

statement: simple_statement NEWLINE
         | if_statement
         | while_statement
         | for_statement;

simple_statement: assignment | string_statement | PASS;
assignment: NAME assignment_operator expression;
assignment_operator: ASSIGN | PLUS_ASSIGN | MINUS_ASSIGN | MULT_ASSIGN | DIV_ASSIGN;

// A standalone triple-quoted string is accepted as a string statement.
string_statement: STRING;

if_statement: IF expression COLON block
              (ELIF expression COLON block)* (ELSE COLON block)?;
while_statement: WHILE expression COLON block (ELSE COLON block)?;
for_statement: FOR NAME IN expression COLON block (ELSE COLON block)?;

// A recursive statement list allows any supported block inside another block.
block: NEWLINE INDENT statement+ DEDENT;

// Lowest to highest precedence: or, and, not, comparison, arithmetic, unary, atom.
expression: or_expression;
or_expression: and_expression (OR and_expression)*;
and_expression: not_expression (AND not_expression)*;
not_expression: NOT not_expression | comparison;
comparison: additive (comparison_operator additive)*;
comparison_operator: LT | LE | GT | GE | EQ | NE;
additive: multiplicative ((PLUS | MINUS) multiplicative)*;
multiplicative: unary ((MULT | DIV | MOD) unary)*;
unary: (PLUS | MINUS) unary | atom;
atom: NAME | NUMBER | STRING | TRUE | FALSE | NONE
    | list_literal | range_call | LPAREN expression RPAREN;
list_literal: LBRACK (expression (COMMA expression)* COMMA?)? RBRACK;
range_call: RANGE LPAREN expression (COMMA expression (COMMA expression)?)? COMMA? RPAREN;
