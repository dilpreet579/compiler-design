%{
#include "y.tab.h"
%}

%%
[0-9]+              { return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

"=="                { return EQ; }
"!="                { return NE; }
"<="                { return LE; }
">="                { return GE; }
"<"                 { return LT; }
">"                 { return GT; }

"&&"                { return AND; }
"||"                { return OR; }
"!"                 { return NOT; }

"+"|"-"|"*"|"/"     { return yytext[0]; }
"("                 { return '('; }
")"                 { return ')'; }

[ \t\n]             ;
.                   { return yytext[0]; }
%%

int yywrap() {
    return 1;
}

