%{
#include <stdio.h>

int lines = 0, words = 0, caps = 0, small = 0;
int digits = 0, numbers = 0, special = 0, delimiters = 0;
int relop = 0, chars = 0, hex = 0, operators = 0;
%}

%%
\n              { lines++; chars++; }
[ \t]+          { chars += yyleng; }
[A-Z]           { caps++; chars++; }
[a-z]           { small++; chars++; }
[0-9]           { digits++; chars++; }

[0-9]+          { numbers++; chars += yyleng; }

"0x"[0-9a-fA-F]+    { hex++; chars += yyleng; }

","|";"|"."|"(" | ")"  { delimiters++; chars++; }

"=="|"!="|"<"|">"|"<="|">="   { relop++; chars += yyleng; }

"+"|"-"|"*"|"/"|"="   { operators++; chars++; }

[a-zA-Z0-9]+   { words++; chars += yyleng; }

.              { special++; chars++; }
%%

int main() {
    yylex();
    printf("\nLines: %d\nWords: %d\n", lines, words);
    printf("Capital Letters: %d\nSmall Letters: %d\n", caps, small);
    printf("Digits: %d\nNumbers: %d\n", digits, numbers);
    printf("Special Characters: %d\n", special);
    printf("Delimiters: %d\nRelational Operators: %d\n", delimiters, relop);
    printf("Operators: %d\nHex Numbers: %d\n", operators, hex);
    printf("Total Characters: %d\n", chars);
    return 0;
}