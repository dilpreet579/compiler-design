%{
#include <stdio.h>
%}

%%
[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,} 
    { printf("Valid Email: %s\n", yytext); }

[0-9]{10} 
    { printf("Valid Mobile: %s\n", yytext); }

([0-9]{1,3}\.){3}[0-9]{1,3} 
    { printf("Valid IP: %s\n", yytext); }

(http|https)://[a-zA-Z0-9./]+ 
    { printf("Valid URL: %s\n", yytext); }

\n ;
. ;
%%

int main() {
    yylex();
    return 0;
}