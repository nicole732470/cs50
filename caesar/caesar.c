#include <cs50.h>
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, string argv[])
{
    int key;
    if (argc != 2)
    {
        printf("Usage: ./caesar key\n");
        return 1;
    }

    else
    {
        string k = argv[1];
        for (int i = 0; i < strlen(k); i++)
        {
            if (!isdigit(k[i]))
            {
                printf("Usage: ./caesar key\n");
                return 1;
            }
        }
        key = atoi(k);
    }

    string p = get_string("plaintext: ");
    printf("ciphertext: ");
    char cipher[strlen(p) + 1];
    for (int i = 0; i < strlen(p); i++)
    {
        if (islower(p[i]))
        {
            cipher[i] = (p[i] - 'a' + key) % 26 + 'a';
        }
        else if (isupper(p[i]))
        {
            cipher[i] = (p[i] - 'A' + key) % 26 + 'A';
        }
        else
        {
            cipher[i] = p[i];
        }
        printf("%c", cipher[i]);
    }
    cipher[strlen(p)] = '\0';
    printf("\n");
    return 0;
}
