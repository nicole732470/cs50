#include <cs50.h>
#include <stdio.h>

int main(void)
{
    int cents;
    do
    {
       cents = get_int("Change owed:");
    }
    while ( cents < 0 );

    int quarters;
    do
    {
       quarters = 0; quarters++;
       cents = cents - 25;
    }
    while ( cents >= 25 );
    printf(".%d/n", quarters);
}
