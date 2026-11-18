%{
    #include <stdio.h>
    #include <stdlib.h>
    extern FILE *yyin;
    int yyerror(const char *s);
    int yylex();
%}

%union
{
    int           num;
    char          *str;
}

%token <num> NUM
%token <str>  STR
%token SEMI NL OTHER

%%
prog:
    stmt
    ;
stmt:
    /* Empty Line */
    | expr SEMI stmt
    | expr SEMI NL stmt
    ;
expr: NUM {printf("This is a number: %d\n", $1);}
    | STR {printf("This is a string: %s\n", $1);}
    | OTHER {}
    ;
%%

int yyerror(const char *s) {
    fprintf(stderr, "Error: %s", s);
    return 0;
}

int main() {
    printf("Enter expression:\n");

    yyparse();

    return 0;
}