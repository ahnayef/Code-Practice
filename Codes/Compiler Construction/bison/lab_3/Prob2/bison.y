%{
#include <stdio.h>
#include <stdlib.h>
int yyerror (const char *s);
int yylex();
%}

%token NUM PLUS MINUS MUL DIV EOL

%%

input:
  | input line
  ;

line:
    EOL
  | E EOL { printf("Result = %d\n", $1); }
  | error EOL { yyerrok; }
  ;


E:
    E PLUS T    { $$ = $1 + $3; }
  | E MINUS T   { $$ = $1 - $3; }
  | T           { $$ = $1; }
  ;

T:
    T MUL F     { $$ = $1 * $3; }
  | T DIV F     { $$ = $1 / $3; }
  | F           { $$ = $1; }
  ;

F:
    NUM       { $$ = $1; }
  ;
%%

int yyerror (const char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main(){
    printf("Enter an expression: ");
    yyparse();
    return 0;
}