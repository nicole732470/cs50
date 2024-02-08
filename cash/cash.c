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
    while(cents >= 25)
    {
       quarters++;
       cents = cents - 25;
    }
    return quarters;

    int dimes;
    dimes = 0;
    while(cents >= 10)
    {
       dimes ++;
       cents = cents - 10;
    }
    return dimes;

    int nickels;
    nickels = 0;
    while(cents >= 5)
    {
       nickels ++;
       cents = cents - 5;
    }
    return nickels;

    int pennies;
    pennies = 0;
    while(cents >= 1)
    {
       pennies ++;
       cents = cents - 1;
    }
    return pennies;

    printf("%d\n", quarters + dimes + nickels + pennies);
}
