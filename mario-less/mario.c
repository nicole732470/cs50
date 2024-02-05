#include <cs50.h>
#include <stdio.h>

int n;
int i;
void print_row(int length);

int main(void)
{
    do
    {
        n = get_int("height:");
    }
    while(n < 0 || n == 0);

    for(i=0; i<n; i++)
    print_row(n);

}

void print_row(int length);

int i;

int main(void)

{
    for (int i=0; i < length; i++)
    {
        printf("#");
    }
}

