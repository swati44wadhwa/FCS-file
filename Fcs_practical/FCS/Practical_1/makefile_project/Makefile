CC = gcc
CFLAGS = -Wall -g
OBJ = main.o calc.o

calc_app: $(OBJ)
	$(CC) $(CFLAGS) -o calc_app $(OBJ)

main.o: main.c calc.h
	$(CC) $(CFLAGS) -c main.c

calc.o: calc.c calc.h
	$(CC) $(CFLAGS) -c calc.c

clean:
	rm -f *.o calc_app
