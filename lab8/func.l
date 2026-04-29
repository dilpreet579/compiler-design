%{
#include "y.tab.h"
%}

%%

"+"     { return PLUS; }
"*"     { return MUL; }
"max"   { return MAX; }
"min"   { return MIN; }
[0-9]+  { yylval = atoi(yytext); return NUMBER; }
[ \t]   ;
\n      return 0;
.       return yytext[0];

%%

int yywrap() {
    return 1;
}
