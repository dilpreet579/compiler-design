%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token NUM

%%
E : E '+' T   { printf("+ "); }
  | T
  ;

T : T '*' F   { printf("* "); }
  | F
  ;

F : '(' E ')'
  | NUM       { printf("%d ", $1); }
  ;
%%

int main() {
    printf("Enter expression: ");
    yyparse();
    printf("\nPostfix expression printed above\n");
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}
