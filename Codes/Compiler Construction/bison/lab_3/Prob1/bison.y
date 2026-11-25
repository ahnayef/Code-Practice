%{
#include <stdio.h>
#include <stdlib.h>
int yyerror (const char *s);
int yylex();
%}

%token NUM PLUS MINUS MUL DIV LP RP EOL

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
    E PLUS E    { $$ = $1 + $3; }
  | E MINUS E   { $$ = $1 - $3; }
  | E MUL E     { $$ = $1 * $3; }
  | E DIV E     { $$ = $1 / $3; }
  | LP E RP     { $$ = $2; }
  | NUM         { $$ = $1; }
  ;

%%

int yyerror (const char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main(){
    printf("Enter expressions :\n");
    yyparse();
    return 0;
}