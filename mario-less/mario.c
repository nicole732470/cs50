#include <cs50.h>
#include <stdio.h>

int n;
int j;
int k;

int main(void)
{
    do
    {
        n = get_int("height:");
    }
        while(n < 0 || n == 0);

    for( j=1; j < n ; j++)
    {
        for ( j=1; j >1; )
        {
            printf("#");
        }

        printf("#\n");
    }
}

void print_row(int length);
{
    for()
    {
        printf("#");
    }
}
