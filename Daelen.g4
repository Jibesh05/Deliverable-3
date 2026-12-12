
grammar Daelen;

// Parser Rules

program
    : NEWLINE* statement (NEWLINE+ statement)* NEWLINE* EOF
    ;

statement
    : forStatement
    | whileStatement
    | ifStatement
    | assignment
    ;

// For Loop Implementation
forStatement
    : FOR IDENTIFIER IN expression COLON block
    ;

block
    : NEWLINE+ statement (NEWLINE+ statement)*
    ;

whileStatement
    : WHILE expression COLON block
    ;

ifStatement
    : IF expression COLON block
    ;

assignment
    : IDENTIFIER (ASSIGN | PLUS_ASSIGN | MINUS_ASSIGN) expression
    ;

// Expressions
expression
    : arithmetic (comparisonOperator arithmetic)?
    ;

comparisonOperator
    : '>' | '<' | '>=' | '<=' | '==' | '!='
    ;

arithmetic
    : term (('+' | '-') term)*
    ;

term
    : atom (('*' | '/' | '%') atom)*
    ;

atom
    : INTEGER
    | IDENTIFIER
    | TRUE
    | FALSE
    | listLiteral
    | '(' expression ')'
    ;

listLiteral
    : '[' (expression (',' expression)*)? ']'
    ;

// Lexer Rules

FOR          : 'for';
IN           : 'in';
WHILE        : 'while';
IF           : 'if';
TRUE         : 'True';
FALSE        : 'False';

COLON        : ':';
ASSIGN       : '=';
PLUS_ASSIGN  : '+=';
MINUS_ASSIGN : '-=';

IDENTIFIER   : [a-zA-Z_][a-zA-Z_0-9]*;
INTEGER      : [0-9]+;

NEWLINE      : '\r'? '\n';
WS           : [ \t]+ -> skip;
