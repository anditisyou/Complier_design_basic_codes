%{
#include <stdio.h>
int yylex();
%}

%option noyywrap

%%
if|else|while|for        { printf("KEYWORD "); }
[a-zA-Z_][a-zA-Z0-9_]*   { printf("IDENTIFIER "); }
[0-9]+                  { printf("NUMBER "); }
[ \t\n]+                { }
.                       { }
%%

int main() {
    yylex();
    return 0;
}
