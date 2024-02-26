#include <cs50.h>
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <ctype.h>

int Grade[] ={1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16};
int calculate_Grade(string text);
int main(void)

{
    string text = get_string("Prompt:");
    int Grade
    if(int Grade > 16)
    {
        printf("Grade 16+\n");
    }
    else if(int Grade < 1)
    {
        printf("Before Grade 1\n");
    }
    else
    {
        printf("Grade,X\n", X=);
    }

}


int calculate_Grade(string text)
{
    int word = 0;
    for(int w = 0; w < strlen(text); w++)
    {
        if text[word]=' '
        word = word + 1
    }
    return int word;

    int sentence = 0;
    for(int s = 0; s < strlen(text); s++)
    {
        if text[word]='.'||'!'||'?'
        sentence = sentence + 1
    }
    return int sentence;

    int letter = 0;
    for(int l = 0; l < strlen(text); l++)
    {
        if isalpha(letter)
        letter = letter + 1
    }
    return int letter;

    float L = 100/(letter/word);
    float S = 100/(word/sentence);
    float Grade = 0.0588 * L - 0.296 * S -15.8
    printf ("Grade:%i\n",i = (int) round(float Grade));
}
