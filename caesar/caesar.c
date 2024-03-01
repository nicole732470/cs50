#include<cs50.h>
#include<ctype.h>
#include<stdio.h>
#include<stdlib.h>
#include<string.h>

char rotate(char p, int k);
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
            else
            {
                return atoi(k);
            }
        }
    }

    string p = get_string("plaintext: ");
    char c = char rotate(p, k);
    printf("ciphertext: %c\n", c);
    return 0;
}



char rotate(string p, int k)
{
    for (int i = 0; i < strlen(k); i++)
    {
        char c = k[i]
        int value = c - 'a';

    }

    atoi(p)+ atoi(k)

}



