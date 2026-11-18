%{
    #include<stdio.h>
    #include<stdlib.h>
    #include<string.h>

    int yylex(void);
    int yyerror(const char *s);
%}

%token NUM PLUS EOL

%%

input:
      /* empty */
    | input expr
    ;

expr:
      NUM EOL {
          printf("Result: %d\n", $1);
      }
    | expr_start EOL {
          printf("Result: %d\n", $1);
      }
    ;

expr_start:
      NUM {
          $$ = $1;
      }
    | expr_start PLUS NUM {
          $$ = $1 + $3;
      }
    ;

%%

int yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main() {
    printf("Enter expressions (e.g. 2 + 1):\n");
    yyparse();
    return 0;
}
