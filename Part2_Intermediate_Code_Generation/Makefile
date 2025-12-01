# Part 3: Intermediate Code Generation - Makefile
# Roll Number: 2003008

main: lexer.l parser.y
	bison -d parser.y 
	flex lexer.l 
	gcc parser.tab.c lex.yy.c 
	./a.out <input.txt> output.txt

clean:
	rm -f *.tab.c *.tab.h lex.yy.c compiler output.txt test_output.txt
