#include <cs50.h>
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <ctype.h>

int calculate_Grade(string text);
int main(void)

{
    string text = get_string("Text:");
    int Grade = calculate_Grade(text);
    if(Grade > 16)
    {
        printf("Grade 16+\n");
    }
    else if(Grade < 1)
    {
        printf("Before Grade 1\n");
    }
    else
    {
        printf("Grade %i\n", Grade);
    }
}


int calculate_Grade(string text)
{
    int word;
    if (text[0] == '\0' ||text[0]==' ')
    {
        word = 0;
    }

    else
    {
        int word = 1;
        for(int w = 0; w < strlen(text); w++)
        {
            if (text[w]==' ')
            word = word + 1;
        }
    }
    printf("w: %i\n", word);

    int sentence = 0;
    for(int s = 0; s < strlen(text); s++)
    {
        if (text[s] == '.' || text[s] == '!' || text[s] == '?')
        sentence = sentence + 1;
    }
    printf("s: %i\n", sentence);

    int letter = 0;
    for(int l = 0; l < strlen(text); l++)
    {
        if (isalpha(text[l]))
        letter = letter + 1;
    }
    printf("l: %i\n", letter);

    float L = (float) letter/ (float) word * 100;
    float S = (float) sentence/ (float) word * 100;
    float X = 0.0588 * L - 0.296 * S -15.8;
    printf("L: %f, S: %f\n", L, S); // Print values of L and S
    return (int) round(X);
}
