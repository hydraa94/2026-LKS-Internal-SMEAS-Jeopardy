#include <stdio.h>
#include <stdlib.h>

void win(void) {
    char flag[128];
    FILE *f = fopen("/flag.txt", "r");

    if (f == NULL) {
        f = fopen("flag.txt", "r");
    }

    if (f == NULL) {
        puts("[!] Flag not found.");
        exit(1);
    }

    fgets(flag, sizeof(flag), f);
    fclose(f);

    printf("Flag: %s\n", flag);
    exit(0);
}

void vuln(void) {
    char name[64];

    printf("What's your name?: ");
    fgets(name, 200, stdin);

    printf("Welcome %s", name);
}

int main(void) {
    setvbuf(stdout, NULL, _IONBF, 0);
    setvbuf(stdin, NULL, _IONBF, 0);

    vuln();

    return 0;
}