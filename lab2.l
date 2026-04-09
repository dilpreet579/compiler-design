%{
#include <stdio.h>
%}

/* Definitions */
keyword     for|while|if|else|int|float|char|return|void
identifier  [a-zA-Z_][a-zA-Z0-9_]*
integer     [0-9]+
floatnum    [0-9]+"."[0-9]+
operator    \+|\-|\*|\/|\+\+|\-\-|\=|\==|\!=|\<|\>|\<=|\>=
separator   \,|\;|\(|\)|\{|\}
esc_seq     \\n|\\t|\\\\

%%

{keyword}      { printf("Keyword: %s\n", yytext); }

{floatnum}     { printf("Float Literal: %s\n", yytext); }
{integer}      { printf("Integer Literal: %s\n", yytext); }

{identifier}   { printf("Identifier: %s\n", yytext); }

{operator}     { printf("Operator: %s\n", yytext); }

{separator}    { printf("Separator: %s\n", yytext); }

{esc_seq}      { printf("Escape Sequence: %s\n", yytext); }

/* Comments */
"//".*         { printf("Single-line Comment: %s\n", yytext); }

"/*"([^*]|\*+[^*/])*\*+"/"   { printf("Multi-line Comment: %s\n", yytext); }

/* Ignore spaces */
[ \t\n]+       ;

.              { printf("Unknown: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter code (Ctrl+D to end):\n");
    yylex();
    return 0;
}

