#include<cs50.h>
#include<ctype.h>
#include<stdio.h>
#include<stdlib.h>
#include<string.h>

int main(int argc, string argv[])
{
    if (argc != 2)
    {
        printf ("Usage: ./caesar key\n");
        return 1;
    }

    string k = argv[1];
    for (int i = 0; i < strlen(k),i++)
    {
        if (!isdigit(k[i]))
        {
            printf("Usage: ./caesar key\n");
            return 1;
        }
    }
    return 0;

    string p = get_string("plaintext: \n");
    string c = get_string("ciphertext: \n");


}


