%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include "bison.tab.h"
    void errorMessage();
%}

%option noyywrap

%%
"true"    { yylval = 1; return TRUE; }
"false"   { yylval = 0; return FALSE; }
"and"     { return AND; }
"or"      { return OR; }
"not"     { return NOT; }
\(        { return LP; }
\)        { return RP; }
\r?\n     { return EOL; }
[ \t]     { }
.         { errorMessage(); }
%%

void errorMessage() {
    printf("Invalid\n");
}
