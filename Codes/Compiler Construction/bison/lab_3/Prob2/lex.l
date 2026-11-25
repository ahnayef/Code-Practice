%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include "bison.tab.h"
    void errorMessage();
%}

%option noyywrap

%%
[0-9]     { yylval = atoi(yytext); return NUM; }
\+        { return PLUS; }
\-        { return MINUS; }
\*        { return MUL; }
\/        { return DIV; }
\r?\n     { return EOL; }
[ \t]     { }
.         { errorMessage(); }
%%

void errorMessage() {
    printf("Invalid\n");
}