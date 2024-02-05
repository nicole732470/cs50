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

    for( int i=0)
    print_row(n);

}

void print_row(int length);
int main(void)
int i;

{
    for (int i=0; i < length; i++)
    {
        printf("#");
    }
}

