/*
 * Roll Number: 2003008
 * 
 * Question: Design Lexical Analysis, Syntax Analysis, Intermediate Code Generation 
 * and Code Generation part of compiler based on the code snippet.
 * 
 * Input Code Snippet:
 * SUB main()
 * suru
 *     INT --> p
 *     INT --> q
 *     p soman 15
 *     q soman p jog 25
 *     print <-- q
 * sesh
 * 
 * Part 2: SYNTAX ANALYSIS
 * This file implements the parser for the custom language using Bison.
 * It defines the grammar rules and builds the parse tree.
 */

%{
	#include <stdio.h>
	#include <stdlib.h>
	#include <string.h>
    #include "symtab.c"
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
program: SUB ID LPAREN RPAREN SURU statements SESH 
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
                   printf("Assignment to variable %s at address %d\n", $1, address);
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
                        printf("Print variable %s at address %d\n", $3, address);
                    }
                    else
                        yyerror();
                }
                ;

exp: ICONST
    {
        $$ = INT_TYPE;
    }
    | ID 
      {
            int address = idcheck($1);

            if(address != -1)
            {
                $$ = INT_TYPE;
            }
            else
                yyerror();
      }
    | exp JOG exp 
      { 
        $$ = INT_TYPE;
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
	printf("\n=================================\n");
	printf("Parsing finished successfully!\n");
	printf("=================================\n");

	return 0;
}
