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
    for (int i = 0; i < strlen(p); i++)
    {
        char c = char rotate(p, key);
        printf("ciphertext: %c\n", c);
        return 0;
    }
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



