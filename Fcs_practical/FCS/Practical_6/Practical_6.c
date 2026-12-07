#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *start = sbrk(0);
    printf("Initial program break      : %p\n", start);

    void *p = sbrk(4096);
    (void)p;
    printf("After sbrk(4096)           : %p\n", sbrk(0));

    int *arr = (int *)malloc(1000 * sizeof(int));
    printf("malloc(1000 ints) returned : %p\n", (void *)arr);
    printf("Program break after malloc : %p\n", sbrk(0));

    free(arr);
    sbrk(-4096);
    printf("After sbrk(-4096)          : %p\n", sbrk(0));
    return 0;
}
