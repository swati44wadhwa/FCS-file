#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        exit(0);            /* child ends immediately */
    }
    sleep(5);               /* parent does not call wait() */
    return 0;
}
