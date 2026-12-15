# MANUAL DE BOLSILLO: C PURO 2026

Aqui tienes lo esencial de C estandar (C17/C23). Minimalista, rapido, sin magia. El abuelo de todos los lenguajes. ;)

## 1. VARIABLES Y TIPOS DE DATOS
C es de tipado estatico y debil. Tu eres responsable de no romper nada.

```c
// Tipos primitivos
int entero = 42;
long grande = 1000000L;
float decimal = 3.14f;
double preciso = 3.14159265358979;
char letra = 'A';
int booleano = 1;  // C no tiene bool nativo (usa 0 y 1)

// Con stdbool.h (C99+)
#include <stdbool.h>
bool flag = true;

// Tamanos (depende de la arquitectura)
#include <stdint.h>
int8_t   byte = 127;
int16_t  corto = 32000;
int32_t  normal = 2000000000;
int64_t  largo = 9000000000000LL;
uint32_t sin_signo = 4000000000U;

// Constantes
#define MAX 100
const int LIMITE = 50;
```

## 2. OPERADORES Y COMPARACIONES
Para matematicas y decisiones logicas.

```c
// Aritmeticos
int suma = 5 + 5;
int modulo = 10 % 3;  // 1
int incremento = 5++;  // primero usa 5, luego suma

// Comparacion (devuelven 1 o 0)
int igual = (5 == 5);
int distinto = (5 != 3);
int mayor = (10 > 5);

// Logicos
int resultado = (1 && 0) || !0;  // 1

// Bits (muy usado en C)
int a = 5 & 3;   // AND: 1
int b = 5 | 3;   // OR: 7
int c = 5 ^ 3;   // XOR: 6
int d = 1 << 3;  // Desplazar: 8
```

## 3. ESTRUCTURAS DE CONTROL
If/else, switch, bucles. Todo clasico.

```c
int edad = 18;

if (edad >= 18) {
    printf("Mayor de edad\n");
} else if (edad > 12) {
    printf("Adolescente\n");
} else {
    printf("Nino\n");
}

// Switch
int dia = 1;
switch (dia) {
    case 1: printf("Lunes\n"); break;
    case 2: printf("Martes\n"); break;
    case 3: printf("Miercoles\n"); break;
    default: printf("Otro\n");
}

// For
for (int i = 0; i < 5; i++) {
    printf("%d\n", i);
}

// While
int contador = 0;
while (contador < 3) {
    printf("%d\n", contador);
    contador++;
}

// Do-while (ejecuta al menos una vez)
do {
    printf("Al menos una vez\n");
} while (0);
```

## 4. ARRAYS Y STRINGS
Los strings en C son arrays de chars terminados en `\0`. <3

```c
// Arrays estaticos
int numeros[5] = {1, 2, 3, 4, 5};
int primero = numeros[0];
int tamano = sizeof(numeros) / sizeof(numeros[0]);  // 5

// Arrays sin inicializar (valores basura, cuidado!)
int datos[10];

// Strings (arrays de chars con \0 al final)
char nombre[20] = "Carlos";
char saludo[] = "Hola mundo";  // El compilador calcula el tamano

// Operaciones con strings
#include <string.h>
char destino[50];

strcpy(destino, "Hola");         // Copiar
strcat(destino, " Mundo");       // Concatenar -> "Hola Mundo"
int longitud = strlen(destino);  // 10
int comparacion = strcmp("abc", "abd");  // <0 si primero es menor

// Iterar sobre arrays
for (int i = 0; i < 5; i++) {
    printf("%d\n", numeros[i]);
}
```

## 5. FUNCIONES
Bloques de codigo reutilizables. Siempre declara el prototipo arriba.

```c
// Prototipo (declaracion)
int sumar(int a, int b);
void saludar(const char* nombre);

// Definicion
int sumar(int a, int b) {
    return a + b;
}

void saludar(const char* nombre) {
    printf("Hola %s\n", nombre);
}

// Paso por valor (no modifica el original)
void duplicar(int valor) {
    valor *= 2;  // Solo cambia la copia
}

// Paso por referencia (con punteros, modifica el original)
void duplicarRef(int* valor) {
    *valor *= 2;  // Modifica el original
}

int x = 10;
duplicarRef(&x);  // x ahora vale 20

// Funcion con multiples retornos (via punteros)
void dividir(int a, int b, int* cociente, int* residuo) {
    *cociente = a / b;
    *residuo = a % b;
}

int c, r;
dividir(10, 3, &c, &r);  // c=3, r=1

int main() {
    saludar("Ana");
    int resultado = sumar(5, 3);
    return 0;
}
```

## 6. PUNTEROS
El corazon de C. Si dominas esto, dominas C. XD

```c
int x = 42;
int* ptr = &x;  // ptr guarda la direccion de x

printf("Valor: %d\n", *ptr);      // 42 (desreferenciar)
printf("Direccion: %p\n", ptr);   // 0x7ffd...

*ptr = 100;  // x ahora vale 100

// Puntero nulo
int* nulo = NULL;

// Aritmetica de punteros
int arreglo[5] = {10, 20, 30, 40, 50};
int* p = arreglo;  // Apunta al primer elemento

printf("%d\n", *p);       // 10
printf("%d\n", *(p + 1)); // 20
printf("%d\n", *(p + 2)); // 30

p++;  // Ahora apunta al segundo elemento
printf("%d\n", *p);   // 20

// Punteros y arrays son casi lo mismo
printf("%d\n", arreglo[2]);  // 30
printf("%d\n", *(arreglo + 2));  // 30 (equivalente)

// Punteros a punteros
int** pp = &ptr;
printf("%d\n", **pp);  // 100
```

## 7. STRUCTS
C no tiene clases, pero tiene structs para agrupar datos.

```c
// Definicion de struct
struct Punto {
    int x;
    int y;
};

// Uso
struct Punto p1;
p1.x = 10;
p1.y = 20;

// Inicializacion
struct Punto p2 = {30, 40};
struct Punto p3 = {.y = 50, .x = 60};  // Designadores

// Typedef para no escribir "struct" siempre
typedef struct {
    char nombre[50];
    int edad;
} Persona;

Persona juan = {"Juan", 30};
printf("%s tiene %d anos\n", juan.nombre, juan.edad);

// Punteros a structs
Persona* ptr = &juan;
printf("%s\n", ptr->nombre);  // -> es atajo para (*ptr).nombre
printf("%d\n", (*ptr).edad);  // Equivalente

// Struct con funciones (estilo OOP manual)
void imprimirPersona(Persona* p) {
    printf("Nombre: %s, Edad: %d\n", p->nombre, p->edad);
}

imprimirPersona(&juan);

// Structs anidados
struct Rectangulo {
    struct Punto origen;
    int ancho;
    int alto;
};

struct Rectangulo r = {{0, 0}, 100, 50};
```

## 8. MEMORIA DINAMICA
Malloc, calloc, realloc, free. Tu gestionas la memoria.

```c
#include <stdlib.h>

// malloc: reserva memoria sin inicializar
int* arr = (int*)malloc(5 * sizeof(int));
if (arr == NULL) {
    printf("Error de memoria\n");
    return 1;
}
arr[0] = 10;
arr[1] = 20;

// calloc: reserva e inicializa a cero
int* ceros = (int*)calloc(10, sizeof(int));  // 10 ints en 0

// realloc: cambia el tamano
arr = (int*)realloc(arr, 10 * sizeof(int));  // Ahora 10 elementos

// free: libera la memoria (OBLIGATORIO)
free(arr);
free(ceros);
arr = NULL;  // Buena practica: poner a NULL despues de free

// Ejemplo: array dinamico de strings
typedef struct {
    char** items;
    int tamano;
    int capacidad;
} ListaStrings;

void agregar(ListaStrings* lista, const char* item) {
    if (lista->tamano >= lista->capacidad) {
        lista->capacidad *= 2;
        lista->items = realloc(lista->items, 
                               lista->capacidad * sizeof(char*));
    }
    lista->items[lista->tamano] = strdup(item);  // strdup copia el string
    lista->tamano++;
}
```

## 9. PREPROCESADOR Y MACROS
El preprocesador trabaja antes de compilar.

```c
// Includes
#include <stdio.h>    // Busca en rutas del sistema
#include "miheader.h" // Busca en directorio actual

// Defines (constantes y macros)
#define PI 3.14159
#define MAX(a, b) ((a) > (b) ? (a) : (b))  // Macro con parametros

int x = MAX(10, 20);  // Se expande a ((10) > (20) ? (10) : (20))

// Macros multilínea
#define SWAP(a, b) do { \
    typeof(a) temp = a; \
    a = b;              \
    b = temp;           \
} while (0)

// Compilacion condicional
#ifdef DEBUG
    printf("Modo debug activo\n");
#endif

#ifndef VERSION
    #define VERSION "1.0.0"
#endif

// Directivas utiles
#error "Detener compilacion"
#warning "Advertencia"
#line 100 "archivo.c"  // Cambia linea/archivo en mensajes de error
```

## 10. ARCHIVOS
Leer y escribir archivos con FILE*.

```c
#include <stdio.h>

// Escribir archivo
FILE* archivo = fopen("datos.txt", "w");
if (archivo == NULL) {
    perror("Error al abrir");
    return 1;
}

fprintf(archivo, "Nombre: %s\n", "Carlos");
fprintf(archivo, "Edad: %d\n", 30);
fclose(archivo);  // CERRAR SIEMPRE

// Leer archivo
archivo = fopen("datos.txt", "r");
if (archivo == NULL) {
    perror("Error");
    return 1;
}

char linea[256];
while (fgets(linea, sizeof(linea), archivo) != NULL) {
    printf("%s", linea);
}
fclose(archivo);

// Leer con fscanf
int edad;
char nombre[50];
fscanf(archivo, "Nombre: %s\nEdad: %d\n", nombre, &edad);

// Modos de apertura
// "r"  - lectura
// "w"  - escritura (sobreescribe)
// "a"  - append (agrega al final)
// "rb" - lectura binaria
// "wb" - escritura binaria

// Archivos binarios
FILE* bin = fopen("datos.bin", "wb");
int numeros[5] = {1, 2, 3, 4, 5};
fwrite(numeros, sizeof(int), 5, bin);
fclose(bin);

bin = fopen("datos.bin", "rb");
int lectura[5];
fread(lectura, sizeof(int), 5, bin);
fclose(bin);
```

## 11. MANEJO DE ERRORES
C no tiene excepciones. Usas codigos de retorno y errno.

```c
#include <errno.h>
#include <string.h>

// Funcion que retorna codigo de error
int dividir(int a, int b, int* resultado) {
    if (b == 0) {
        return -1;  // Codigo de error
    }
    *resultado = a / b;
    return 0;  // Exito
}

int resultado;
if (dividir(10, 0, &resultado) != 0) {
    printf("Error: division por cero\n");
}

// errno (variable global con el ultimo error)
FILE* f = fopen("no_existe.txt", "r");
if (f == NULL) {
    printf("Error %d: %s\n", errno, strerror(errno));
    // Error 2: No such file or directory
}

// perror imprime el error actual
perror("No se pudo abrir");
```

## 12. COMPILACION
Comandos basicos con gcc/clang.

```bash
# Compilar basico
gcc programa.c -o programa

# Con advertencias (SIEMPRE usar esto)
gcc -Wall -Wextra -std=c17 programa.c -o programa

# Con optimizacion
gcc -O2 programa.c -o programa

# Con debug (para gdb)
gcc -g programa.c -o programa

# Compilar multiples archivos
gcc -c archivo1.c archivo2.c
gcc archivo1.o archivo2.o -o programa

# Con Makefile (lo normal en proyectos reales)
make
```

## 13. NOVEDADES C23
Lo nuevo que ya puedes usar.

```c
// true/false/bool nativos (ya no necesitas stdbool.h)
bool flag = true;

// nullptr (puntero nulo tipado)
int* ptr = nullptr;

// typeof (como en C++)
int x = 10;
typeof(x) y = 20;  // y es int

// constexpr (constante en tiempo de compilacion)
constexpr int MAX = 100;

// Atributos estandar
[[deprecated("Usa nuevaFuncion")]] void viejaFuncion() {}
[[nodiscard]] int calcular() { return 42; }

// if con inicializacion (como C++)
if (int x = obtenerValor(); x > 0) {
    printf("Positivo: %d\n", x);
}
```

Fin del manual. A compilar con -Wall -Wextra se ha dicho. ;)
