%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token NUMBER

%%

exp : exp '+' term   { $$ = $1 + $3; printf("Add: %d + %d = %d\n", $1, $3, $$); }
    | exp '-' term   { $$ = $1 - $3; printf("Sub: %d - %d = %d\n", $1, $3, $$); }
    | term           { $$ = $1; }
    ;

term : term '*' factor { $$ = $1 * $3; printf("Mul: %d * %d = %d\n", $1, $3, $$); }
     | factor          { $$ = $1; }
     ;

factor : '(' exp ')' { $$ = $2; }
       | NUMBER      { $$ = $1; printf("Number: %d\n", $1); }
       ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}
