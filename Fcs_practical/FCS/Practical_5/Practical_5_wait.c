#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  (PID %d) is working...\n", getpid());
        sleep(2);
        printf("Child  finished.\n");
        exit(5);
    } else {
        int status;
        printf("Parent (PID %d) is waiting for the child...\n", getpid());
        wait(&status);
        printf("Parent: child exited with status %d\n", WEXITSTATUS(status));
    }
    return 0;
}
