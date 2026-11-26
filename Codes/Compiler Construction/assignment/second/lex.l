%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include "bison.tab.h"
    void errorMessage();
%}

%option noyywrap
nums [0-9]+

%%
{nums}  { yylval = atoi(yytext); return NUM; }
\+        { return PLUS; }
\r?\n     { return EOL; }
[ \t]     { }
.         { errorMessage(); }
%%

void errorMessage() {
    printf("Invalid\n");
}