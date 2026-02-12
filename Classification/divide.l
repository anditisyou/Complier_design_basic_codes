%{
#include <stdio.h>
FILE *fe, *fo, *fpp, *fpnp;
%}

%%
[0-9]+              { 
                        int num = atoi(yytext);
                        int i = 0 , n = num/2 , flag = 0 ;
                        if (num % 2 == 0) {
                            fprintf(fe, "%d\n", num);
                        } else {
                            fprintf(fo, "%d\n", num);
                        }
                        for( i = 2 ; i < n ; i++){
                            if(num % i == 0){
                                flag++;
                                break;
                            }
                        }
                        if(flag == 0 && num > 1){
                            fprintf(fpp, "%d\n", num);
                        } else if(num > 1){
                            fprintf(fpnp, "%d\n", num);
                        }
                    }
.|\n                 { fprintf(yyout, "%c", yytext[0]); }
%%

int yywrap(){
    return 1;
}

int main(){
    yyin = fopen("numbers.txt", "r");
    yyout = fopen("text.txt", "w");
    fe = fopen("even.txt", "w");
    fo = fopen("odd.txt", "w");
    fpp = fopen("prime.txt","w");
    fpnp = fopen("non_prime.txt","w");
    yylex();
    fclose(yyin);
    fclose(yyout);
    fclose(fo);
    fclose(fe);
    fclose(fpp);
    fclose(fpnp);
    return 0;
}