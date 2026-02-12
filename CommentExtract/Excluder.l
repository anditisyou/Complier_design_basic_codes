%{
#include<stdio.h>
FILE *fp;
%}

%%
"//".*\n             { fprintf(fp, "%s", yytext); }
"/*"(.|\n)*?"*/"     { fprintf(fp, "%s", yytext); }
.|\n                 { fprintf(yyout, "%c", yytext[0]); }
%%

int yywrap(){
    return 1;
}

int main(){
    yyin = fopen("Comment.txt", "r");
    yyout = fopen("Uncomment.txt", "w");
    fp = fopen("OnlyComment.txt", "w");
    yylex();
    fclose(yyin);
    fclose(yyout);
    fclose(fp);
    return 0;
}