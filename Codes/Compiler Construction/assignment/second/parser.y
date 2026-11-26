%{
#include <stdio.h>
#include <stdlib.h>
int yyerror (const char *s);
int yylex();
%}

%token NUM PLUS EOL

%%
input:
  | input line
  ;

line:
    EOL
  | E EOL { printf("= %d\n", $1); }
  | error EOL { yyerrok; }
  ;

E:
    E PLUS NUM  { $$ = $1 + $3; }
  | NUM         { $$ = $1; }
  ;

%%

int yyerror (const char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main(){
    yyparse();
    return 0;
}