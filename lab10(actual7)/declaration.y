%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token TYPE ID NUMBER CHARCONST

%%

declaration : TYPE declarator_list ';'
            {
                printf("Valid Declaration Statement\n");
            }
            ;

declarator_list : declarator
                | declarator ',' declarator_list
                ;

declarator : ID
           | ID '=' value
           ;

value : NUMBER
      | CHARCONST
      ;

%%

void yyerror(const char *s) {
    printf("Invalid Declaration Statement\n");
}

int main() {
    printf("Enter declaration:\n");
    yyparse();
    return 0;
}

