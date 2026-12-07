#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child: replacing itself with the ls command\n");
        execl("/bin/ls", "ls", "-l", "Practical_5.c", NULL);
        perror("exec failed");
    } else {
        wait(NULL);
        printf("Parent: child has completed\n");
    }
    return 0;
}
