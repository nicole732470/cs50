#include <cs50.h>
#include <stdio.h>

int n;
void print_row(int spaces, int length);

int main(void)
{
    do
    {
        n = get_int("height:");
    }
    while (n < 0 || n == 0);

    for (int i = 0; i < n; i++)
    {
        print_row(n - 1 - i, i + 1);
    }
}

void print_row(int spaces, int length)
{
    {
        for (int i = 0; i < spaces; i++)
        {
            printf(" ");
        }
        for (int i = 0; i < length; i++)
        {
            printf("#");
        }
    }
    printf("\n");
}
