#include <stdio.h>

int main(int argc, char **argv) {
    char caracter;
    FILE *archivo;
    if (argc < 2) {
        printf("Error fatal, faltan argumentos\n");
        return -1;
    }
    archivo = fopen(argv[1], "r");
    if (archivo == NULL) {
        printf("Error no se pudo abrir el archivo %s\n", argv[1]);
        return -1;
    }
    while ((caracter = fgetc(archivo)) != EOF) {
        putchar(caracter);
    }
    fclose(archivo);
    return 0;
}
