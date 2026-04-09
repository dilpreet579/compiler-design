%{
#include "y.tab.h"
%}

%%

"&"        return '&';
"|"        return '|';
"=="       return EQ;
"!="       return NE;
"!"        return '!';
[a-zA-Z]+  return ID;
\n         return 0;
[ \t]      ;   // ignore spaces

.          return yytext[0];

%%

int yywrap() {
    return 1;
}