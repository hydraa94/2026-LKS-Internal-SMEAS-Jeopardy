#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <time.h>

void setup(void) {
    setbuf(stdin, NULL);
    setbuf(stdout, NULL);
    setbuf(stderr, NULL);
}

__attribute__((noinline))
void jackpot(void) {
    FILE *fp = fopen("flag.txt", "r");

    if (!fp) {
        puts("flag.txt missing");
        exit(1);
    }

    char flag[128];
    fgets(flag, sizeof(flag), fp);

    printf("balance: 0 chips\nflag: %s", flag);

    fclose(fp);
}

int main(void) {
    setup();
    srand(time(NULL));

    char charm[32];
    int bet, guess, result;
    long chips = 100;

    puts("Welcome to the Golden Wheel Casino!");
    printf("Bring a lucky charm: ");
    read(0, charm, 128);

    printf("Place your bet: ");
    scanf("%d", &bet);

    printf("Pick a number (0-36): ");
    scanf("%d", &guess);

    result = rand() % 37;

    if (guess == result) {
        chips += (long)bet * 35;
        printf("Ball landed on %d, you won!\n", result);
    } else {
        chips -= bet;
        printf("Ball landed on %d, you lost.\n", result);
    }

    printf("Balance: %ld chips\n", chips);

    return 0;
}