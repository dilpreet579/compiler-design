%{
#include <stdio.h>
#include <stdlib.h>

int count = 0;
int yylex();
void yyerror(const char *s);
%}

%%
P : '(' P ')' P   { count++; }
  | /* empty */
  ;
%%

int main() {
    printf("Enter parentheses string: ");
    yyparse();
    printf("Balanced Parentheses\n");
    printf("Matching pairs: %d\n", count);
    return 0;
}

void yyerror(const char *s) {
    printf("Unbalanced Parentheses\n");
    exit(0);
}

