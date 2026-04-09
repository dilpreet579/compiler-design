%{
#include <stdio.h>
#include <stdlib.h>

int citations[1000] = {0};
int references[1000] = {0};
int years[1000];
int year_count = 0;
int total_refs = 0;
%}

%%
\[[0-9]+\] {
    int num;
    sscanf(yytext, "[%d]", &num);
    citations[num]++;
}

^[0-9]+\. {
    int num;
    sscanf(yytext, "%d.", &num);
    references[num]++;
    total_refs++;
}

(19[0-9]{2}|20[0-9]{2}) {
    int year = atoi(yytext);
    years[year_count++] = year;
}

%%

int main() {
    yylex();

    printf("\n--- Analysis ---\n");

    for(int i=1;i<100;i++) {
        if(citations[i] && !references[i])
            printf("Missing reference: [%d]\n", i);

        if(references[i] && !citations[i])
            printf("Uncited reference: [%d]\n", i);

        if(references[i] > 1)
            printf("Duplicate reference: [%d]\n", i);
    }

    printf("\nDistinct Years:\n");
    for(int i=0;i<year_count;i++)
        printf("%d ", years[i]);

    printf("\nTotal References: %d\n", total_refs);

    return 0;
}

int yywrap() {
    return 1;
}