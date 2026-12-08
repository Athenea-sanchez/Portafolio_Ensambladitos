#include <stdio.h>

int main(int argc, char **argv) {
    char *nombre = "Mi Nombre";
    FILE *archivo;
    if (argc < 2) {
        printf("Error fatal, faltan argumentos\n");
        return -1;
    }
    archivo = fopen(argv[1], "w");
    if (archivo == NULL) {
        printf("Error: No se pudo abrir el archivo %s\n", argv[1]);
        return -1;
    }
    fprintf(archivo, "%s\n", nombre);
    fclose(archivo);
    return 0;
}
