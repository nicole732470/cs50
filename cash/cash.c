#include <cs50.h>
#include <stdio.h>

int a;
int j;
int q;
int d;
int n;
int p;

int main(void)
{
    do
    {
       a = get_float("Change owed:");
    }
    while(a<1);

    a = q * 25 + d * 10 + n * 5 + p * 1;
    j = q + d + n + p;

    printf ( "%d\n", j );
}
