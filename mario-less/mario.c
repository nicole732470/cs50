#include <cs50.h>
#include <stdio.h>

int n;
int i;
void print_row(int length);

int main(void)
{
    do
    {
        int n = get_int("height:");
    }
    while(n < 0 || n == 0);

    print_row(height);

}

void print_row(int length);
{
    for(i=0;i<length;i++)
    {
        printf("#");
    }
}
