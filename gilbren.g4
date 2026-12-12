grammar WhileLoop;

program
    : (statement | NEWLINE)* EOF
    ;

statement
    : whileStmt
    | ifStmt
    | assignmentStmt
    | passStmt
    ;

whileStmt
    : WHILE condition COLON NEWLINE block
    | WHILE condition COLON simpleStmt NEWLINE?
    ;

ifStmt
    : IF condition COLON NEWLINE block
      (ELIF condition COLON NEWLINE block)*
      (ELSE COLON NEWLINE block)?
    ;

assignmentStmt
    : IDENTIFIER ASSIGN expr NEWLINE?
    | IDENTIFIER compoundAssignOp expr NEWLINE?
    ;

compoundAssignOp
    : PLUS_ASSIGN
    | MINUS_ASSIGN
    | STAR_ASSIGN
    | SLASH_ASSIGN
    ;

passStmt
    : PASS NEWLINE?
    ;

simpleStmt
    : assignmentStmt
    | passStmt
    ;

block
    : (statement | NEWLINE)+
    ;

// Boolean conditions supporting True/False, parentheses, comparisons, and logical operators
condition
    : NOT condition                          # NotCondition
    | condition AND condition                # AndCondition
    | condition OR condition                 # OrCondition
    | LPAREN condition RPAREN                # ParenCondition
    | expr compOp expr                       # ComparisonCondition
    | TRUE                                   # TrueCondition
    | FALSE                                  # FalseCondition
    | expr                                   # ExprCondition
    ;

compOp
    : EQ
    | NEQ
    | LTE
    | GTE
    | LT
    | GT
    ;

// Generalized expressions for loop conditions, assignments, and arithmetic
expr
    : expr (STAR | SLASH | DSLASH | MOD) expr   # MulDivExpr
    | expr (PLUS | MINUS) expr                  # AddSubExpr
    | LPAREN expr RPAREN                        # ParenExpr
    | NUMBER                                    # NumberExpr
    | STRING                                    # StringExpr
    | TRUE                                      # BoolTrueExpr
    | FALSE                                     # BoolFalseExpr
    | IDENTIFIER                                # VarExpr
    ;

// Keywords
WHILE  : 'while' ;
IF     : 'if' ;
ELIF   : 'elif' ;
ELSE   : 'else' ;
PASS   : 'pass' ;
AND    : 'and' ;
OR     : 'or' ;
NOT    : 'not' ;
TRUE   : 'True' ;
FALSE  : 'False' ;

// Compound & Assignment Operators (longer tokens first)
PLUS_ASSIGN  : '+=' ;
MINUS_ASSIGN : '-=' ;
STAR_ASSIGN  : '*=' ;
SLASH_ASSIGN : '/=' ;
ASSIGN       : '=' ;

// Comparison Operators (longer tokens first)
EQ  : '==' ;
NEQ : '!=' ;
LTE : '<=' ;
GTE : '>=' ;
LT  : '<' ;
GT  : '>' ;

// Arithmetic & Grouping Tokens
PLUS   : '+' ;
MINUS  : '-' ;
STAR   : '*' ;
SLASH  : '/' ;
DSLASH : '//' ;
MOD    : '%' ;
COLON  : ':' ;
LPAREN : '(' ;
RPAREN : ')' ;

IDENTIFIER
    : [a-zA-Z_][a-zA-Z_0-9]*
    ;

NUMBER
    : [0-9]+ ('.' [0-9]+)?
    ;

STRING
    : '"' (~["\r\n])* '"'
    | '\'' (~['\r\n])* '\''
    ;

NEWLINE
    : '\r'? '\n'
    ;

WS
    : [ \t]+ -> skip
    ;