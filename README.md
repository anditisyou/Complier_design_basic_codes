# To compile the compiler code we need to follow the rules like this for the windows11: #

win_flex tokens.l
gcc lex.yy.c -o tokens
.\tokens.exe
