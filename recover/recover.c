#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

int is_start_of_jpeg(uint8_t buffer[]);
int main(int argc, char *argv[])
{
    if (argc != 2)
    {
        printf("Usage: ./recover filename\n");
        return 1;
    }

    FILE *input_file = fopen(argv[1], "r");

    if (input_file == NULL)
    {
        printf("Couldn't open file.\n");
        return 1;
    }

    uint8_t buffer[512];
    int count = 0;
    FILE *output_file = NULL;
    char filename[8];

    while (fread(buffer, 1, 512, input_file) == 512)
    {
        if (is_start_of_jpeg(buffer))
        {
            if (output_file != NULL)
            {
                fclose(output_file);
            }

            sprintf(filename, "%03i.jpg", count);
            output_file = fopen(filename, "w");
            if (output_file =          = NULL)
            {
                printf("Could not open output file %s\n", filename);
                fclose(input_file); // 如果打开文件失败，先关闭输入文件
                return 1;
            }
            count++;
        }

        if (output_file != NULL)
        {
            fwrite(buffer, 512, 1, output_file);
        }
    }

    if (output_file != NULL)
    {
        fclose(output_file);
    }

    fclose(input_file);
    return 0;
}

int is_start_of_jpeg(uint8_t buffer[])
{
    if (buffer[0] == 0xff && buffer[1] == 0xd8 && buffer[2] == 0xff && (buffer[3] & 0xf0) == 0xe0)
    {
        return 1;
    }
    else
    {
        return 0;
    }
}
