%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);

int op;  // 1=+, 2=*, 3=max, 4=min
%}

%token NUMBER PLUS MUL MAX MIN

%%

expr : '(' PLUS   { op = 1; } nums ')' { printf("%d\n", $4); }
     | '(' MUL    { op = 2; } nums ')' { printf("%d\n", $4); }
     | '(' MAX    { op = 3; } nums ')' { printf("%d\n", $4); }
     | '(' MIN    { op = 4; } nums ')' { printf("%d\n", $4); }
     ;

nums : nums NUMBER {
            if(op == 1) $$ = $1 + $2;
            else if(op == 2) $$ = $1 * $2;
            else if(op == 3) $$ = ($1 > $2) ? $1 : $2;
            else if(op == 4) $$ = ($1 < $2) ? $1 : $2;
      }
     | NUMBER { $$ = $1; }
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
