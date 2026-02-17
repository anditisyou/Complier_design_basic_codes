%{
#include <stdio.h>
FILE *fo;
%}

%%
[<][a-zA-Z0-9" "]+[>] {
    fprintf(fo, "%s\n", yytext);
}
[<]['!'][a-zA-Z0-9" "]+[>] {
    fprintf(fo, "%s\n", yytext);
}
[<][/][a-zA-Z0-9]+[>] {
    fprintf(fo, "%s\n", yytext);
}
%%

int yywrap(){
    return 1;
}
int main(int argc, char *argv[]){
    yyin = fopen(argv[1], "r");
    fo = fopen(argv[2], "w");
    yylex();
    fclose(fo);
    return 0;
}
