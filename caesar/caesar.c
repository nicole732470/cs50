#include<cs50.h>
#include<ctype.h>
#include<stdio.h>
#include<stdlib.h>

int main(int argc, string argv[])
{

    if (argc != 2)
    {
        do
        {
            printf("Usage: ./caesar key\n");
            return 1;
        }
        while (argc == 2 && isalnum(argv[1]));
        return 0;
    }

}
