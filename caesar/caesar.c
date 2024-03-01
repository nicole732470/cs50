#include<cs50.h>
#include<ctype.h>
#include<stdio.h>
#include<stdlib.h>
#include<string.h>

char rotate(char p, int key);
int main(int argc, string argv[])
{
    if (argc != 2)
    {
        printf ("Usage: ./caesar key\n");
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
        int key = atoi(k);
    }

    string p = get_string("plaintext: ");
    char cipher[strlen(p)+1];
    for (int i = 0; i < strlen(p); i++)
    {
        if (islower(p[i]))
        {
            cipher[i] = p[i]-'a' + key;
        }
        else if (isupper(p[i]))
        {
            cipher[i] = p[i]-'A' + key;
        }
        else
        {
            cipher[i] = p[i];
        }
        printf("ciphertext: %c", cipher[i]);
    }
    printf("\n");
    return 0;
}
