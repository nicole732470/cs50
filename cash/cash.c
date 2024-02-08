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
    quarters = 0;
    do
    {
       quarters++;
       cents = cents - 25;
    }
    while ( cents >= 25 );
    printf("%d\n", quarters);

    int dimes;
    dimes = 0;
    cents = cents - 25 * quarters;
    
    do
    {
       dimes++;
       cents = cents - 10;
    }
    while ( cents >= 10 );
    printf("%d\n", dimes);
}
