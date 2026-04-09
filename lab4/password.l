%{
#include <stdio.h>
#include <string.h>
%}

%%
.* {
    int len = strlen(yytext);
    int upper=0, lower=0, digit=0, special=0;

    for(int i=0;i<len;i++){
        if(yytext[i]>='A' && yytext[i]<='Z') upper=1;
        else if(yytext[i]>='a' && yytext[i]<='z') lower=1;
        else if(yytext[i]>='0' && yytext[i]<='9') digit=1;
        else special=1;
    }

    if(len>=8 && upper && lower && digit && special)
        printf("Valid Password\n");
    else
        printf("Invalid Password\n");
}
%%

int main(){
    printf("Enter password:\n");
    yylex();
    return 0;
}