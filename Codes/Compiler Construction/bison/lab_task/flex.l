%{
    #include<stdio.h>
    #include<stdlib.h>
    #include<string.h>

    #include "bison.tab.h"

    void errorMessage(void);
%}

%option noyywrap

%%

[0-9]+ {
    yylval = atoi(yytext);
    return NUM;
}

"+"     {
    return PLUS;
}

\r?\n[ \t]*/[+]    { }
\r?\n return EOL;


[ \t]+   { }

.       { errorMessage(); }

%%

void errorMessage(void) {
    printf("Invalid Input!\n");
}
