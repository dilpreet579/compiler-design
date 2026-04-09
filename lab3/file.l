%{
#include <stdio.h>
%}

%%

"auto"|"register"|"static"|"extern"        { printf("Storage Class: %s\n", yytext); }

"int"|"float"|"char"|"double"|"void"|
"if"|"else"|"for"|"while"|"return"         { printf("Keyword: %s\n", yytext); }

"+"|"-"|"*"|"/"|"%"|"++"|"--"|"=="|"!="|
"<"|">"|"<="|">="|"="                     { printf("Operator: %s\n", yytext); }

[0-9]+                                     { printf("Integer Literal: %s\n", yytext); }

[0-9]+"."[0-9]+                            { printf("Float Literal: %s\n", yytext); }

"#include"[ ]*"<".*">"                     { printf("Preprocessor Directive: %s\n", yytext); }

"#define".*                                { printf("Macro Definition: %s\n", yytext); }

"(" | ")" | "{" | "}" | ";" | ","          { printf("Separator: %s\n", yytext); }

"//".*                                     { printf("Single-line Comment: %s\n", yytext); }

"/*"([^*]|[\r\n]|"*"[^/])*"*/"             { printf("Multi-line Comment\n"); }

"\\n"|"\\t"|"\\\\"                         { printf("Escape Sequence: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*                     { printf("Identifier: %s\n", yytext); }

[ \t\n]+                                   ;   // Ignore whitespace

.                                          { printf("Unknown: %s\n", yytext); }

%%

int main() {
    printf("Enter C code:\n");
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}