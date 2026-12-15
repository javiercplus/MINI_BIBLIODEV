# MANUAL DE BOLSILLO: C++ 2026

Aqui tienes lo esencial de C++ moderno (C++20/23). Potente, rapido, sin garbage collector. ;)

## 1. VARIABLES Y TIPOS DE DATOS
C++ es de tipado estatico. Usa `auto` para inferencia cuando el tipo es obvio.

```cpp
// Tipos primitivos
int entero = 42;
double decimal = 3.14;
bool flag = true;
char letra = 'A';

// Inferencia de tipo (auto)
auto mensaje = "Hola mundo";  // const char*
auto numero = 100;            // int
auto pi = 3.14;               // double

// Constantes
const int MAX = 100;
constexpr double PI = 3.14159;  // Constante en tiempo de compilacion

// Referencias (alias)
int x = 10;
int& ref = x;  // ref es otro nombre para x
ref = 20;      // x ahora vale 20
```

## 2. OPERADORES Y COMPARACIONES
Para matematicas y decisiones logicas.

```cpp
// Aritmeticos
int suma = 5 + 5;
int modulo = 10 % 3;  // 1

// Comparacion
bool igual = (5 == 5);
bool distinto = (5 != 3);
bool mayor = (10 > 5);

// Logicos
bool resultado = (true && false) || !false;

// Strings (usa == directamente, no como Java)
#include <string>
std::string a = "C++";
std::string b = "C++";
bool mismo = (a == b);  // TRUE
```

## 3. ESTRUCTURAS DE CONTROL
If/else, switch moderno, y if con inicializacion.

```cpp
int edad = 18;

if (edad >= 18) {
    std::cout << "Mayor de edad\n";
} else if (edad > 12) {
    std::cout << "Adolescente\n";
} else {
    std::cout << "Nino\n";
}

// If con inicializacion (variable solo visible en el if)
if (auto valor = obtenerValor(); valor > 0) {
    std::cout << "Positivo: " << valor << "\n";
}

// Switch tradicional
switch (edad) {
    case 18:
        std::cout << "Dieciocho\n";
        break;
    case 21:
        std::cout << "Veintiuno\n";
        break;
    default:
        std::cout << "Otro\n";
}

// Switch con inicializacion (C++17)
switch (auto dia = obtenerDia(); dia) {
    case 1: std::cout << "Lunes\n"; break;
    case 2: std::cout << "Martes\n"; break;
    default: std::cout << "Otro\n";
}
```

## 4. COLECCIONES ("TABLAS")
Arrays, vectors, strings, maps. Los vectors son los reyes. <3

```cpp
#include <vector>
#include <array>
#include <map>
#include <string>

// Arrays estaticos (tamano fijo, en stack)
std::array<int, 5> numeros = {1, 2, 3, 4, 5};
int primero = numeros[0];

// Vectores (tamano dinamico, los mas usados)
std::vector<std::string> frutas = {"manzana", "pera"};
frutas.push_back("banana");  // Agregar
frutas.push_back("uva");
int tamano = frutas.size();
std::string primera = frutas[0];

// Maps (clave-valor)
std::map<std::string, int> edades;
edades["Juan"] = 30;
edades["Ana"] = 25;
int edadJuan = edades["Juan"];  // 30

// Verificar si existe
if (edades.contains("Juan")) {
    std::cout << "Juan existe\n";
}

// Strings
std::string nombre = "Carlos";
nombre += " Perez";  // Concatenar
int longitud = nombre.length();
```

## 5. BUCLES
For tradicional, range-based for, y while.

```cpp
// For tradicional
for (int i = 0; i < 5; i++) {
    std::cout << i << "\n";
}

// Range-based for (el mas usado para colecciones)
std::vector<std::string> frutas = {"manzana", "pera", "banana"};
for (const auto& fruta : frutas) {
    std::cout << fruta << "\n";
}

// Modificar elementos
for (auto& fruta : frutas) {
    fruta = "Modificado";
}

// While
int contador = 0;
while (contador < 3) {
    std::cout << contador << "\n";
    contador++;
}

// Do-while
do {
    std::cout << "Al menos una vez\n";
} while (false);
```

## 6. FUNCIONES Y LAMBDAS
Funciones normales, paso por referencia, y funciones lambda.

```cpp
// Funcion basica
int sumar(int a, int b) {
    return a + b;
}

// Paso por referencia (modifica el original)
void duplicar(int& valor) {
    valor *= 2;
}

// Paso por referencia constante (no modifica)
void imprimir(const std::string& texto) {
    std::cout << texto << "\n";
}

// Valores por defecto
void saludar(const std::string& nombre, int veces = 1) {
    for (int i = 0; i < veces; i++) {
        std::cout << "Hola " << nombre << "\n";
    }
}

// Funcion lambda (funcion anonima)
auto multiplicar = [](int a, int b) -> int {
    return a * b;
};

int resultado = multiplicar(5, 3);

// Lambda que captura variables
int factor = 10;
auto multiplicarPorFactor = [factor](int x) {
    return x * factor;
};

// Lambda con captura por referencia
int contador = 0;
auto incrementar = [&contador]() {
    contador++;
};
```

## 7. PUNTEROS Y MEMORIA
Lo que hace a C++ poderoso (y peligroso). XD

```cpp
// Puntero basico
int x = 42;
int* ptr = &x;  // ptr apunta a x
std::cout << *ptr << "\n";  // 42 (desreferenciar)
*ptr = 100;  // x ahora vale 100

// Puntero nulo
int* nulo = nullptr;

// New y delete (evitar en C++ moderno)
int* dinamico = new int(50);  // Asignar en heap
delete dinamico;  // Liberar memoria

// Arrays dinamicos
int* arreglo = new int[10];
delete[] arreglo;  // Liberar array

// Smart pointers (USAR ESTO en C++ moderno)
#include <memory>

// unique_ptr (propiedad unica, se libera automaticamente)
auto unico = std::make_unique<int>(42);
std::cout << *unico << "\n";
// No necesitas delete, se libera al salir del scope

// shared_ptr (propiedad compartida, conteo de referencias)
auto compartido = std::make_shared<int>(100);
auto copia = compartido;  // Ahora hay 2 referencias
// Se libera cuando la ultima referencia desaparece
```

## 8. CLASES Y STRUCTS
Programacion orientada a objetos.

```cpp
// Struct (todo publico por defecto)
struct Punto {
    int x;
    int y;
    
    // Metodo
    void imprimir() const {
        std::cout << "(" << x << ", " << y << ")\n";
    }
};

// Class (todo privado por defecto)
class Persona {
private:
    std::string nombre;
    int edad;

public:
    // Constructor
    Persona(const std::string& n, int e) : nombre(n), edad(e) {}
    
    // Metodos
    void saludar() const {
        std::cout << "Hola, soy " << nombre << "\n";
    }
    
    // Getters
    std::string getNombre() const { return nombre; }
    int getEdad() const { return edad; }
};

// Uso
Punto p{10, 20};
p.imprimir();

Persona persona("Carlos", 30);
persona.saludar();
```

## 9. MANEJO DE ERRORES
Exceptions con try/catch.

```cpp
#include <stdexcept>

// Funcion que lanza excepcion
double dividir(double a, double b) {
    if (b == 0) {
        throw std::runtime_error("Division por cero");
    }
    return a / b;
}

// Capturar excepciones
try {
    double resultado = dividir(10, 0);
    std::cout << resultado << "\n";
} catch (const std::runtime_error& e) {
    std::cerr << "Error: " << e.what() << "\n";
} catch (const std::exception& e) {
    std::cerr << "Error general: " << e.what() << "\n";
} catch (...) {
    std::cerr << "Error desconocido\n";
}
```

## 10. CARACTERISTICAS MODERNAS (C++17/20/23)
Lo nuevo que debes usar.

```cpp
#include <optional>
#include <variant>
#include <tuple>

// Structured bindings (C++17)
std::pair<int, std::string> obtenerDatos() {
    return {42, "respuesta"};
}

auto [numero, texto] = obtenerDatos();
std::cout << numero << " " << texto << "\n";

// If constexpr (C++17) - condicion en tiempo de compilacion
template<typename T>
auto procesar(T valor) {
    if constexpr (std::is_integral_v<T>) {
        return valor * 2;
    } else {
        return valor;
    }
}

// Optional (C++17) - valor que puede o no existir
std::optional<int> buscar(int id) {
    if (id == 42) return 42;
    return std::nullopt;
}

if (auto resultado = buscar(42); resultado.has_value()) {
    std::cout << "Encontre: " << resultado.value() << "\n";
}

// Ranges (C++20) - procesamiento de colecciones
#include <ranges>
#include <vector>

std::vector<int> nums = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};

auto pares = nums | std::views::filter([](int n) { return n % 2 == 0; })
                  | std::views::transform([](int n) { return n * 2; });

for (int n : pares) {
    std::cout << n << " ";  // 4 8 12 16 20
}

// Concepts (C++20) - restricciones en templates
template<typename T>
concept Numerico = std::is_arithmetic_v<T>;

template<Numerico T>
T sumar(T a, T b) {
    return a + b;
}

// Modules (C++20) - reemplazo de headers (aun en adopcion)
// import <iostream>;
// import <vector>;
```

Fin del manual. A compilar con -std=c++20 se ha dicho. ;)
