#include<cs50.h>
#include<ctype.h>
#include<stdio.h>
#include<stdlib.h>
#include<string.h>

string decrypt(char p, int k);
int main(int argc, string argv[])
{
    if (argc != 2)
    {
        printf ("Usage: ./caesar key\n");
        return 1;
    }

    string k = argv[1];
    for (int i = 0; i < strlen(k); i++)
    {
        if (!isdigit(k[i]))
        {
            printf("Usage: ./caesar key\n");
            return 1;
        }
    }

    string p = get_string("plaintext: ");
    string c = string decrypt(p);
     printf("ciphertext: %s\n", c);
            return 0;
        }

    for (int n= 0; n < strlen (p); n++)
    {
        if(!isalpha(p[n]))
        {
            printf("ciphertext: p\n");
            return 0;
        }
        else
        {
            string c = string decrypt(p);
            printf("ciphertext: %s\n", c);
            return 0;
        }
    }
}

string decrypt(string p)
{


    atoi(p)+ atoi(k)

}



