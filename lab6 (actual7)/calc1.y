%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
int yyerror(const char *s);
%}

%token NUMBER
%left '+' '-'
%left '*'

%%

exp:
      exp '+' term   { printf("exp -> exp + term\n"); }
    | exp '-' term   { printf("exp -> exp - term\n"); }
    | term           { printf("exp -> term\n"); }
    ;

term:
      term '*' factor { printf("term -> term * factor\n"); }
    | factor          { printf("term -> factor\n"); }
    ;

factor:
      '(' exp ')'     { printf("factor -> (exp)\n"); }
    | NUMBER          { printf("factor -> number\n"); }
    ;

%%

int main() {
    printf("Enter expression:\n");
    yyparse();
}

int yyerror(const char *s) {
    printf("Error\n");
    return 0;
}

