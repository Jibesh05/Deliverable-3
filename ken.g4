grammar ken;

program
    : NL0* (statement0 (NL0+ statement0)* NL0*)? EOF
    ;

statement0 : assignment | ifStatement0 | whileStatement0 | forStatement0 ;
statement1 : assignment | ifStatement1 | whileStatement1 | forStatement1 ;
statement2 : assignment | ifStatement2 | whileStatement2 | forStatement2 ;
statement3 : assignment | ifStatement3 | whileStatement3 | forStatement3 ;
statement4 : assignment | ifStatement4 | whileStatement4 | forStatement4 ;
statement5 : assignment ;

ifStatement0
    : IF expression COLON suite0
      (NL0+ ELIF expression COLON suite0)*
      (NL0+ ELSE COLON suite0)?
    ;

ifStatement1
    : IF expression COLON suite1
      (NL1+ ELIF expression COLON suite1)*
      (NL1+ ELSE COLON suite1)?
    ;

ifStatement2
    : IF expression COLON suite2
      (NL2+ ELIF expression COLON suite2)*
      (NL2+ ELSE COLON suite2)?
    ;

ifStatement3
    : IF expression COLON suite3
      (NL3+ ELIF expression COLON suite3)*
      (NL3+ ELSE COLON suite3)?
    ;

ifStatement4
    : IF expression COLON suite4
      (NL4+ ELIF expression COLON suite4)*
      (NL4+ ELSE COLON suite4)?
    ;

whileStatement0 : WHILE expression COLON suite0 ;
whileStatement1 : WHILE expression COLON suite1 ;
whileStatement2 : WHILE expression COLON suite2 ;
whileStatement3 : WHILE expression COLON suite3 ;
whileStatement4 : WHILE expression COLON suite4 ;

forStatement0 : FOR IDENTIFIER IN expression COLON suite0 ;
forStatement1 : FOR IDENTIFIER IN expression COLON suite1 ;
forStatement2 : FOR IDENTIFIER IN expression COLON suite2 ;
forStatement3 : FOR IDENTIFIER IN expression COLON suite3 ;
forStatement4 : FOR IDENTIFIER IN expression COLON suite4 ;

suite0
    : assignment
    | NL1+ statement1 (NL1+ statement1)*
    ;

suite1
    : assignment
    | NL2+ statement2 (NL2+ statement2)*
    ;

suite2
    : assignment
    | NL3+ statement3 (NL3+ statement3)*
    ;

suite3
    : assignment
    | NL4+ statement4 (NL4+ statement4)*
    ;

suite4
    : assignment
    | NL5+ statement5 (NL5+ statement5)*
    ;

assignment
    : IDENTIFIER assignmentOperator expression
    ;

assignmentOperator
    : ASSIGN
    | PLUS_ASSIGN
    | MINUS_ASSIGN
    | STAR_ASSIGN
    | SLASH_ASSIGN
    | PERCENT_ASSIGN
    ;

expression : logicalOr ;

logicalOr
    : logicalAnd (OR logicalAnd)*
    ;

logicalAnd
    : logicalNot (AND logicalNot)*
    ;

logicalNot
    : NOT logicalNot
    | comparison
    ;

comparison
    : additive ((LT | LE | GT | GE | EQ | NE) additive)*
    ;

additive
    : multiplicative ((PLUS | MINUS) multiplicative)*
    ;

multiplicative
    : unary ((STAR | SLASH | PERCENT) unary)*
    ;

unary
    : (PLUS | MINUS) unary
    | primary
    ;

primary
    : IDENTIFIER (LPAREN (expression (COMMA expression)* COMMA?)? RPAREN)?
    | INTEGER
    | FLOAT
    | STRING
    | TRUE
    | FALSE
    | listLiteral
    | LPAREN expression RPAREN
    ;

listLiteral
    : LBRACK (expression (COMMA expression)* COMMA?)? RBRACK
    ;

// --- Keywords ---
IF : 'if' ;
ELIF : 'elif' ;
ELSE : 'else' ;
WHILE : 'while' ;
FOR : 'for' ;
IN : 'in' ;
AND : 'and' ;
OR : 'or' ;
NOT : 'not' ;
TRUE : 'True' ;
FALSE : 'False' ;

// --- Operators & Delimiters ---
PLUS_ASSIGN : '+=' ;
MINUS_ASSIGN : '-=' ;
STAR_ASSIGN : '*=' ;
SLASH_ASSIGN : '/=' ;
PERCENT_ASSIGN : '%=' ;

EQ : '==' ;
NE : '!=' ;
LE : '<=' ;
GE : '>=' ;
ASSIGN : '=' ;
LT : '<' ;
GT : '>' ;

PLUS : '+' ;
MINUS : '-' ;
STAR : '*' ;
SLASH : '/' ;
PERCENT : '%' ;
COLON : ':' ;
LPAREN : '(' ;
RPAREN : ')' ;
LBRACK : '[' ;
RBRACK : ']' ;
COMMA : ',' ;

// --- Literals & Identifiers ---
FLOAT
    : DIGITS '.' DIGITS* EXPONENT?
    | '.' DIGITS EXPONENT?
    | DIGITS EXPONENT
    ;

INTEGER : DIGITS ;

STRING
    : '"' ('\\' . | ~["\\\r\n])* '"'
    | '\'' ('\\' . | ~['\\\r\n])* '\''
    ;

IDENTIFIER
    : [a-zA-Z_] [a-zA-Z_0-9]*
    ;

// --- Whitespace, Indentation & Comments (Ken) ---
NL5 : EOL ([ \t]* EOL)* ('\t\t\t\t\t' | '                    ') ;
NL4 : EOL ([ \t]* EOL)* ('\t\t\t\t' | '                ') ;
NL3 : EOL ([ \t]* EOL)* ('\t\t\t' | '            ') ;
NL2 : EOL ([ \t]* EOL)* ('\t\t' | '        ') ;
NL1 : EOL ([ \t]* EOL)* ('\t' | '    ') ;
NL0 : EOL ([ \t]* EOL)* ;

TRIPLE_SINGLE_COMMENT
    : '\'\'\'' .*? '\'\'\'' -> skip
    ;

TRIPLE_DOUBLE_COMMENT
    : '"""' .*? '"""' -> skip
    ;

LINE_COMMENT
    : '#' ~[\r\n]* -> skip
    ;

WS : [ \t]+ -> skip ;

fragment EOL
    : '\r'? '\n'
    | '\r'
    | '\f'
    ;

fragment DIGITS : [0-9]+ ;
fragment EXPONENT : [eE] [+-]? DIGITS ;
