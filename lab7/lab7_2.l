%{
#include "y.tab.h"
%}

%%
[0-9]+  { yylval = atoi(yytext); return NUM; }
"+"     return '+';
"*"     return '*';
"("     return '(';
")"     return ')';
\n      return 0;
[ \t]   ;   // ignore spaces
.       ;
%%

int yywrap() {
    return 1;
}

