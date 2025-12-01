/*
 * Roll Number: 2003008
 * 
 * Question: Design Lexical Analysis, Syntax Analysis, Intermediate Code Generation 
 * and Code Generation part of compiler based on the code snippet.
 * 
 * Part 3: INTERMEDIATE CODE GENERATION - Parser with Code Generation
 */

%{
	#include <stdio.h>
	#include <stdlib.h>
	#include <string.h>
    #include "symtab.c"
    #include "codeGen.c"
	void yyerror();
	extern int lineno;
	extern int yylex();
%}

%union
{
    char str_val[100];
    int int_val;
}

%token SUB SURU SESH PRINT SOMAN JOG DECLARE PRINTOP
%token LPAREN RPAREN
%token<str_val> ID
%token<int_val> ICONST
%token<int_val> INT

%left JOG

%type<int_val> exp

%start program

%%
program: SUB ID LPAREN RPAREN SURU {gen_code(START, -1);} statements SESH 
         {gen_code(HALT, -1);}
         ;

statements: statements statement 
          | 
          ;

statement: declaration
         | assignment
         | print_statement
         ;

declaration: INT DECLARE ID
            {
                insert($3, $1);
            }
            ;

assignment: ID SOMAN exp
           {
               int address = idcheck($1);

               if(address != -1)
               {
                   gen_code(STORE, address);
               }
               else
                   yyerror();
           }
           ;

print_statement: PRINT PRINTOP ID
                {
                    int address = idcheck($3);

                    if(address != -1)
                    {
                        gen_code(PRINT_INT_VALUE, address);
                    }
                    else
                        yyerror();
                }
                ;

exp: ICONST
    {
        gen_code(LD_INT, $1);
    }
    | ID 
      {
            int address = idcheck($1);

            if(address != -1)
            {
                gen_code(LD_VAR, address);
            }
            else
                yyerror();
      }
    | exp JOG exp 
      { 
        gen_code(ADD, -1); 
      }
    ;

%%

void yyerror ()
{
	printf("Syntax error at line %d\n", lineno);
	exit(1);
}

int main (int argc, char *argv[])
{
	yyparse();
	printf("\nParsing finished successfully!\n");

    print_code();

	return 0;
}
