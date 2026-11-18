%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>

    #include "bison.tab.h"
    void errorMessage();
%}
%option noyywrap

number [0-9]+
string [a-zA-Z][a-zA-Z0-9]+

%%
{number}    {yylval.num = atoi(yytext); return NUM;}
{string}    {yylval.str = strdup(yytext); return STR;}
";"         {return SEMI;}
\r?\n       {return NL;}
.           {errorMessage(); return OTHER;}
%%

void errorMessage() {
    printf("Invalid Input! <%s>\n", yytext);
}