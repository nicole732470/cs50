#include <cs50.h>
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <ctype.h>

int calculate_Grade(string text);
int main(void)

{
    string text = get_string("Prompt:");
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
        printf("Grade,%i\n", Grade);
    }
}

int calculate_Grade(string text)
{
    int word = 0;
    for(int w = 0; w < strlen(text); w++)
    {
        if (text[word]==' ')
        word = word + 1;
    }
    return word;

    int sentence = 0;
    for(int s = 0; s < strlen(text); s++)
    {
        if (text[word] == '.' || text[word] == '!' || text[word] == '?')
        sentence = sentence + 1;
    }
    return sentence;

    int letter = 0;
    for(int l = 0; l < strlen(text); l++)
    {
        if (isalpha(letter))
        letter = letter + 1;
    }
    return letter;

    float L = 100/(letter/word);
    float S = 100/(word/sentence);
    float X = 0.0588 * L - 0.296 * S -15.8;
    return (int) round(X);
}
