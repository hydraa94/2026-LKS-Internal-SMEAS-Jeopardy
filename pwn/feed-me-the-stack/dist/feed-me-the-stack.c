#include <signal.h>
#include <stdio.h>
#include <stdlib.h>

void win(void) {
    char flag[128];
    FILE *f = fopen("/flag.txt", "r");

    if (f == NULL) {
        f = fopen("flag.txt", "r");
    }

    if (f == NULL) {
        puts("[!] Flag tidak ditemukan. Coba di server deploy.");
        exit(1);
    }

    fgets(flag, sizeof(flag), f);
    fclose(f);

    puts("============================================");
    puts("[+] MONSTER KENYANG! Kamu berhasil memberinya makan!");
    puts("============================================");
    printf("[+] Flag: %s\n", flag);
    exit(0);
}

void handler(int sig) {
    (void)sig;
    puts("\n[!] MONSTER MELEDAK! Kamu memberinya makan terlalu banyak!");
    puts("[!] Tapi monster itu baik hati, jadi ini hadiahnya:");
    win();
}

int main(void) {
    char stack[256];

    setvbuf(stdout, NULL, _IONBF, 0);
    setvbuf(stdin, NULL, _IONBF, 0);

    signal(SIGSEGV, handler);

    puts("============================================");
    puts("           FEED ME THE STACK!");
    puts("============================================");
    puts("Aku monster kelaparan. Aku mau makan MBG!");
    puts("Tapi SPPG cuma bisa kasih aku 256 porsi.");

    printf("> Feed me the stack: ");
    fgets(stack, 512, stdin);

    printf("> Gulp! Kamu kasih: %s\n", stack);

    puts("> The food isnt delicious enough? I Want MBG!!");

    return 0;
}