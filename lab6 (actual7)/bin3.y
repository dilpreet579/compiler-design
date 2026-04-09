%{
#include <stdio.h>

int yylex();
int yyerror(const char *s);

float base;
%}

%union {
    float fval;
}

%token ZERO ONE
%type <fval> S L R B

%%

S:
    L '.' R   { printf("Decimal = %f\n", $1 + $3); }
  | L         { printf("Decimal = %f\n", $1); }
  ;

L:
    L B   { $$ = $1 * 2 + $2; }
  | B     { $$ = $1; }
  ;

R:
    B R   { $$ = $1 / base + $2; base *= 2; }
  | B     { $$ = $1 / base; base *= 2; }
  ;

B:
    ZERO  { $$ = 0; }
  | ONE   { $$ = 1; }
  ;

%%

int main() {
    base = 2.0;   // initialize base
    printf("Enter binary number:\n");
    yyparse();
    return 0;
}

int yyerror(const char *s) {
    printf("Error: %s\n", s);
    return 0;
}
