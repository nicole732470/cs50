#include <cs50.h>
#include <ctype.h>
#include <math.h>
#include <stdio.h>
#include <string.h>

int calculate_Grade(string text);
int main(void)

{
    string text = get_string("Text:");
    int Grade = calculate_Grade(text);
    if (Grade > 16)
    {
        printf("Grade 16+\n");
    }
    else if (Grade < 1)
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
    if (text[0] == '\0' || text[0] == ' ')
    {
        word = 0;
    }

    else
    {
        word = 1;
        for (int w = 0; w < strlen(text); w++)
        {
            if (text[w] == ' ')
                word = word + 1;
        }
    }

    int sentence = 0;
    for (int s = 0; s < strlen(text); s++)
    {
        if (text[s] == '.' || text[s] == '!' || text[s] == '?')
            sentence = sentence + 1;
    }

    int letter = 0;
    for (int l = 0; l < strlen(text); l++)
    {
        if (isalpha(text[l]))
            letter = letter + 1;
    }

    float L = (float) letter / (float) word * 100;
    float S = (float) sentence / (float) word * 100;
    float X = 0.0588 * L - 0.296 * S - 15.8;
    return (int) round(X);
}
