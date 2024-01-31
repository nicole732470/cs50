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
        j = 1; j<n ;j++
    }
    while(j = n);

    for (;  n > 1 || n == 1; n--)
    {
        printf("#");
    }
    printf("\n");

}
