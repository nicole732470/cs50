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

    for (int i = 0; i < strlen(argv[1]),i++)
    {
        if (isdigit(argv[argv[i]]))
        {
            return 0;
        }
        else
        {
            printf("Usage: ./caesar key\n");
            return 1;
        }
    }
}




}
