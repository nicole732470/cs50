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
       cents = get_int("Change owed:");
    }
    while ( cents < 0 );

    do
    {
       quarters = 0; quarters++;
       cents = cents - 25;
    }
    while ( cents >= 25 );
}
