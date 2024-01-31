#include <cs50.h>
#include <stdio.h>

int n;
int main(void)
{
    do
    {
        n = get_int("height:");
    }
        while(n < 0 || n == 0);
{
    do
    {
        printf("#\n");
    }
        while(n > 1 || n == 1);
}

}
