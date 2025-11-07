%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int yylex();
void yyerror();

extern FILE *yyin;
FILE *fpOut;
%}

%union { char vname[10]; int val; }

%left '+' '-'
%left '*' '/'

%token <vname> NAME
%type <vname> expression

%%

input:
      line '\n' input
    | '\n' input
    | /* empty */
    ;

line:
    NAME '=' expression {
        fprintf(fpOut, "MOV %s, AX\n", $1);
    }
    ;

expression:
      NAME '+' NAME {
          fprintf(fpOut, "MOV AX, %s\n", $1);
          fprintf(fpOut, "ADD AX, %s\n", $3);
      }
    | NAME '-' NAME {
          fprintf(fpOut, "MOV AX, %s\n", $1);
          fprintf(fpOut, "SUB AX, %s\n", $3);
      }
    | NAME '*' NAME {
          fprintf(fpOut, "MOV AX, %s\n", $1);
          fprintf(fpOut, "MUL AX, %s\n", $3);
      }
    | NAME '/' NAME {
          fprintf(fpOut, "MOV AX, %s\n", $1);
          fprintf(fpOut, "DIV AX, %s\n", $3);
      }
    | NAME {
          fprintf(fpOut, "MOV AX, %s\n", $1);
          strcpy($$, $1);
      }
    ;

%%

int main() {
    FILE *fpInput;

    fpInput = fopen("input.txt", "r");
    if (fpInput == NULL) {
        printf("file read error\n");
        exit(1);
    }

    fpOut = fopen("output.txt", "w");
    if (fpOut == NULL) {
        printf("file creation error\n");
        exit(1);
    }

    yyin = fpInput;
    yyparse();

    fclose(fpInput);
    fclose(fpOut);
    return 0;
}

void yyerror() {
    fprintf(stderr, "Syntax error\n");
}

