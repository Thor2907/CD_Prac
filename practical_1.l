%{ 
#include <stdio.h> 
#include <math.h> 
FILE *fp; 
%} 
 
digit      [0-9]+ 
header     "#include<"[a-z]+".h>" 
inbuilt    printf|scanf|clrscr|getch|exit 
comment    "/*".*"*/" 
mainfunc   "void main()" 
datatype   (int|char|float) 
operator   "+"|"-"|"*"|"/" 
relational "<"|">"|"<="|">="|"=="|"!=" 
logical    "&&"|"||" 
word       [a-zA-Z_][a-zA-Z0-9_]* 
terminator ";" 
bracket1   "{" 
bracket2   "}" 
 
%% 
 
{digit}       { printf("\n Number :: %s", yytext); } 
{header}      { printf("\n Header File :: %s", yytext); } 
{inbuilt}     { printf("\n Function :: %s", yytext); } 
{comment}     { printf("\n Comment :: %s", yytext); } 
{mainfunc}    { printf("\n Main Function :: %s", yytext); } 
{datatype}    { printf("\n Datatype :: %s", yytext); } 
{operator}    { printf("\n Operator :: %s", yytext); } 
{relational}  { printf("\n Relational Operator :: %s", yytext); } 
{logical}     { printf("\n Logical Operator :: %s", yytext); } 
{word}        { printf("\n Identifier :: %s", yytext); } 
{terminator}  { printf("\n Terminator :: %s", yytext); } 
{bracket1}    { printf("\n Opening Bracket :: %s", yytext); } 
{bracket2}    { printf("\n Closing Bracket :: %s", yytext); } 
 
%% 
 
int main(int argc, char *argv[]) { 
    
        fp = fopen(argv[1], "r"); 
        if(fp != NULL) { 
            yyin = fp; 
            yylex(); 
    } 
    return 0; 
    
    }
    
    
    
    
