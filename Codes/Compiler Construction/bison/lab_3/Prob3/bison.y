%{
#include <stdio.h>
#include <stdlib.h>
int yyerror (const char *s);
int yylex();
%}

%token TRUE FALSE AND OR NOT LP RP EOL

%%
input:
  | input line
  ;

line:
    EOL
  | E EOL { printf("Result = %s\n", $1 ? "true" : "false"); }
  | error EOL { yyerrok; }
  ;

E:
    E AND E     { $$ = $1 && $3; }
  | E OR E      { $$ = $1 || $3; }
  | NOT E       { $$ = !$2; }
  | TRUE        { $$ = 1; }
  | FALSE       { $$ = 0; }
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
