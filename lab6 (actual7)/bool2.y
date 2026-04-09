%{
#include <stdio.h>

int yylex();
int yyerror(const char *s);
%}

%token ID EQ NE
%left '|'
%left '&'
%right '!'
%left EQ NE

%%

exp:
      exp '&' exp   { printf("AND\n"); }
    | exp '|' exp   { printf("OR\n"); }
    | exp EQ exp    { printf("EQUAL\n"); }
    | exp NE exp    { printf("NOT EQUAL\n"); }
    | '!' exp       { printf("NOT\n"); }
    | '(' exp ')'
    | ID            { printf("ID\n"); }
    ;

%%

int main() {
    printf("Enter expression:\n");
    yyparse();
}

int yyerror(const char *s) {
    printf("Error: %s\n", s);
    return 0;
}