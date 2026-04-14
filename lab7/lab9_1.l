%{
#include "y.tab.h"
%}

%%
"("     return '(';
")"     return ')';
\n      return 0;
.       ;   // ignore others
%%

int yywrap() {
    return 1;
}

