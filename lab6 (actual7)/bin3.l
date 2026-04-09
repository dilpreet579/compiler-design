%{
#include "y.tab.h"
%}

%%

0        return ZERO;
1        return ONE;
"."      return '.';
\n       return 0;
[ \t]    ;   // ignore spaces

.        return yytext[0];

%%

int yywrap() {
    return 1;
}