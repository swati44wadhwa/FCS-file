#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void show(const char *msg)
{
    char line[128];
    FILE *f = fopen("/proc/self/status", "r");
    printf("%s\n", msg);
    while (fgets(line, sizeof line, f))
        if (!strncmp(line, "VmSize", 6) || !strncmp(line, "VmRSS", 5))
            printf("   %s", line);
    fclose(f);
}

int main()
{
    size_t n = 200UL * 1024 * 1024;
    show("1. At start");
    char *buf = malloc(n);
    show("2. After malloc(200 MB) - allocated but not used");
    memset(buf, 1, n);
    show("3. After writing to all pages - memory utilised");
    free(buf);
    show("4. After free()");
    return 0;
}
