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
        | input line
    ;

line:
            EOL
        | expr EOL {
                    printf("Result: %d\n", $1);
            }
        ;

expr:
            NUM {
          $$ = $1;
      }
        | expr PLUS NUM {
          $$ = $1 + $3;
      }
    ;

%%

int yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main() {
    printf("Enter expressions (new lines inside an expression are allowed):\n");
    yyparse();
    return 0;
}
