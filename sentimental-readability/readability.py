from cs50 import get_string

text = get_string("Input: ")

letters = 0
sentences = 0

if len(text) == 0 or text[0] == ' ':
    words = 0
else:
    words = 1
    for c in text:
        if c == ' ':
            words += 1
        if c.isalpha():
            letters += 1
        elif c in [".", "!", "?"]:
            sentences += 1

L = (letters / words) * 100
S = (sentences / words) * 100
X = round(0.0588 * L - 0.296 * S - 15.8)

if X >= 16:
    print("Grade 16+")
elif X < 1:
    print("Before Grade 1")
else:
    print(f"Grade: {X}")
