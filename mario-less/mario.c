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

    do
    {
        printf("#");
        printf("\n");
    }
        while( j < n || j ==n );

    for (j = 1 ; j < n || j == n; j++)
    {
        printf("#");

    }

    printf("\n");

}
