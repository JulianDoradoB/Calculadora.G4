grammar Calculadora;

prog: (stat NEWLINE?)* EOF ;

stat
    : ID '=' expresion ';'?   # Asignacion
    | expresion ';'?          # ExprStat
    ;

expresion
    : '-' expresion                     # Negativo
    | expresion '^' expresion           # Potencia
    | expresion op=('*'|'/') expresion  # MultDiv
    | expresion op=('+'|'-') expresion  # AddSub
    | '(' expresion ')'                 # Parentesis
    | funcion                           # Funciones
    | NUMBER                            # Numero
    | ID                                # Variable
    ;

funcion
    : ID '(' expresion ')'              # FuncionBasica
    ;

NUMBER  : [0-9]+ ('.' [0-9]+)? ;
ID      : [a-zA-Z_][a-zA-Z_0-9]* ;
NEWLINE : [\r\n]+ ;
WS      : [ \t]+ -> skip ;
