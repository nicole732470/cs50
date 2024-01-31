#include <cs50.h>
#include <stdio.h>

int n;
int j;
int main(void)
{
    do
    {
        n = get_int("height:");
    }
        while(n < 0 || n == 0);
        
    for( ; n == 0 ; n--)
    {
    for (j = n ; j == 0; j--)
    {
        printf("#");
        printf("\n");
    }
    }
}
