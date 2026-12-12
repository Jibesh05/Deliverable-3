grammar Danny;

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

// Supporting loop and conditional rules for independent testing.
forStatement
    : FOR IDENTIFIER IN expression COLON block
    ;

whileStatement
    : WHILE expression COLON block
    ;

ifStatement
    : IF expression COLON block
    ;

// Temporary block rule; the final grammar will enforce indentation.
block
    : NEWLINE+ statement (NEWLINE+ statement)*
    ;

// Variable Assignments
assignment
    : IDENTIFIER (ASSIGN | PLUS_ASSIGN | MINUS_ASSIGN
                 | MULT_ASSIGN | DIV_ASSIGN | MOD_ASSIGN) expression
    ;

// Range Function: stop, start/stop, or start/stop/step.
rangeFunction
    : RANGE '(' expression (',' expression (',' expression)?)? ')'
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
    : unary (('*' | '/' | '%') unary)*
    ;

unary
    : ('+' | '-') unary
    | atom
    ;

atom
    : INTEGER
    | IDENTIFIER
    | TRUE
    | FALSE
    | listLiteral
    | rangeFunction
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
RANGE        : 'range';

COLON        : ':';
ASSIGN       : '=';
PLUS_ASSIGN  : '+=';
MINUS_ASSIGN : '-=';
MULT_ASSIGN  : '*=';
DIV_ASSIGN   : '/=';
MOD_ASSIGN   : '%=';

IDENTIFIER   : [a-zA-Z_][a-zA-Z_0-9]*;
INTEGER      : [0-9]+;
NEWLINE      : '\r'? '\n';
WS           : [ \t]+ -> skip;
