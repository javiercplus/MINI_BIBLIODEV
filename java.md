# MANUAL DE BOLSILLO: JAVA 2026

Aqui tienes lo esencial de Java. Directo al grano, sin ceremonias innecesarias. ;)

## 1. VARIABLES Y TIPOS DE DATOS
Java es de tipado estatico. Desde hace años, `var` es tu amigo para inferencia local.

```java
// Tipos primitivos (van en minuscula, son rapidos)
int entero = 42;
double decimal = 3.14;
boolean flag = true;
char letra = 'A';

// Tipos de referencia (Objetos)
String texto = "Hola mundo";
Integer numeroObjeto = 100; // Wrapper class

// Inferencia de tipos (var) -> El compilador deduce el tipo
var mensaje = "Esto es un String"; 
var lista = new java.util.ArrayList<String>();
```

## 2. OPERADORES Y COMPARACIONES
Ojo: Para objetos (como Strings), usa `.equals()`, nunca `==`. XD

```java
// Aritmeticos
int suma = 5 + 5;
int modulo = 10 % 3; // Residuo: 1

// Comparacion (Primitivos)
boolean igual = (5 == 5);
boolean distinto = (5 != 3);

// Comparacion (Objetos / Strings) <- IMPORTANTE
String a = "Java";
String b = "Java";
boolean mismoValor = a.equals(b); // TRUE
// boolean mismoObjeto = (a == b); // Cuidado, compara referencias de memoria

// Logicos
boolean resultado = (true && false) || !false;
```

## 3. ESTRUCTURAS DE CONTROL
El clasico if/else y el switch moderno (expresiones y pattern matching).

```java
int edad = 18;

if (edad >= 18) {
    System.out.println("Mayor de edad");
} else if (edad > 12) {
    System.out.println("Adolescente");
} else {
    System.out.println("Nino");
}

// Switch moderno (Expresion, sin break, devuelve valor)
String dia = "LUNES";
String tipoDia = switch (dia) {
    case "LUNES", "MARTES", "MIERCOLES", "JUEVES", "VIERNES" -> "Laboral";
    case "SABADO", "DOMINGO" -> "Fin de semana";
    default -> "Desconocido";
};

// Pattern Matching en switch (Estandar desde Java 21+)
Object obj = "Texto";
String tipo = switch (obj) {
    case String s -> "Es un string: " + s.length();
    case Integer i -> "Es un entero";
    case null -> "Es nulo";
    default -> "Otro tipo";
};
```

## 4. COLECCIONES ("TABLAS")
Donde guardas y estructuras tus datos. <3

```java
import java.util.List;
import java.util.Map;
import java.util.ArrayList;
import java.util.HashMap;

// Arrays (Tamano fijo)
int[] numeros = {1, 2, 3, 4, 5};
int primero = numeros[0];

// List (Ordenada, tamano dinamico)
List<String> frutas = new ArrayList<>();
frutas.add("manzana");
frutas.add("pera");
// Forma moderna e inmutable (Java 9+)
List<String> frutasFijas = List.of("uva", "melon");

// Map (Clave-valor, como un diccionario)
Map<String, Integer> edades = new HashMap<>();
edades.put("Juan", 30);
int edadJuan = edades.getOrDefault("Juan", 0); // Devuelve 0 si no existe
// Forma moderna e inmutable
Map<String, String> capitales = Map.of("Mexico", "CDMX", "Colombia", "Bogota");
```

## 5. BUCLES
Para repetir cosas sin volverte loco.

```java
// For tradicional
for (int i = 0; i < 5; i++) {
    System.out.println(i);
}

// For-each (El mas usado para colecciones)
for (String fruta : frutas) {
    System.out.println(fruta);
}

// While
int contador = 0;
while (contador < 3) {
    System.out.println(contador);
    contador++;
}
```

## 6. METODOS (FUNCIONES)
Bloques de codigo reutilizables. Define siempre el tipo de retorno.

```java
// Metodo con retorno y parametros
public static String saludar(String nombre, int veces) {
    return ("Hola " + nombre + "! ").repeat(veces); // .repeat() es genial
}

// Metodo void (no retorna nada)
public static void imprimirMensaje() {
    System.out.println("Ejecutando...");
}

// Llamada
String mensaje = saludar("Ana", 2);
```

## 7. MANEJO DE ERRORES
Porque el codigo nunca falla... hasta que falla. XD

```java
// Try-catch-finally clasico
try {
    int resultado = 10 / 0;
} catch (ArithmeticException e) {
    System.out.println("Error matematico: " + e.getMessage());
} catch (Exception e) {
    System.out.println("Error general");
} finally {
    System.out.println("Esto se ejecuta siempre");
}

// Try-with-resources (Cierra archivos/conexiones automaticamente)
try (var lector = new java.io.BufferedReader(new java.io.FileReader("archivo.txt"))) {
    String linea = lector.readLine();
} catch (Exception e) {
    System.out.println("Fallo la lectura");
}
```

## 8. HERRAMIENTAS MODERNAS DEL DIA A DIA
Lo que te ahorra horas de codigo boilerplate.

```java
// Records (Java 14+) -> Clases inmutables para solo guardar datos. Adiós getters/setters.
public record Usuario(String nombre, int edad) {}
Usuario u = new Usuario("Carlos", 25);
System.out.println(u.nombre()); // Acceso directo, sin getNombre()

// Text Blocks (Java 15+) -> Strings multilinea sin escapar todo
String json = """
    {
        "nombre": "Carlos",
        "edad": 25
    }
    """;

// Streams (Procesamiento de colecciones)
List<String> nombres = List.of("ana", "carlos", "beatriz");
List<String> mayusculas = nombres.stream()
    .filter(n -> n.length() > 3)
    .map(String::toUpperCase)
    .toList(); // ["CARLOS", "BEATRIZ"]
```

Fin del manual. A compilar se ha dicho. ;)
