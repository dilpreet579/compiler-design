%{
#include <stdio.h>
#include <stdlib.h>
%}

%%
[0-9]+      { printf("%s", yytext); }
[+\-*/()]   { printf("%s", yytext); }
\n          { printf("\n"); }
.           { printf("Invalid Expression\n"); exit(0); }
%%

int main() {
    printf("Enter expression:\n");
    yylex();
    printf("\n(Use calculator for final BODMAS result)\n");
    return 0;
}