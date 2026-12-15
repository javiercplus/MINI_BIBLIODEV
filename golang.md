# MANUAL DE BOLSILLO: GOLANG 2026

Aqui tienes lo esencial de Go. Simple, rapido, sin magia. ;)

## 1. VARIABLES Y TIPOS DE DATOS
Go es de tipado estatico. Usa `:=` para declaracion corta, es lo mas comun.

```go
// Declaracion explicita
var entero int = 42
var decimal float64 = 3.14
var texto string = "Hola mundo"
var booleano bool = true

// Declaracion corta (inferencia de tipo, la mas usada)
edad := 30
nombre := "Carlos"
activo := true

// Constantes
const PI = 3.14159
const MAX_INTENTOS = 5
```

## 2. OPERADORES Y COMPARACIONES
Para tomar decisiones y hacer matematicas.

```go
// Aritmeticos
suma := 5 + 5
modulo := 10 % 3  // Devuelve 1

// Comparacion (Devuelven booleanos)
igual := (5 == 5)
distinto := (5 != 3)
mayor := (10 > 5)
menorIgual := (10 <= 10)

// Logicos
resultado := (true && false) || !false

// Comparacion de strings (usa ==, no .equals())
a := "Go"
b := "Go"
mismo := (a == b)  // TRUE
```

## 3. ESTRUCTURAS DE CONTROL (IF / ELSE / SWITCH)
Go no tiene parentesis en las condiciones. El switch no necesita break. XD

```go
edad := 18

if edad >= 18 {
    fmt.Println("Mayor de edad")
} else if edad > 12 {
    fmt.Println("Adolescente")
} else {
    fmt.Println("Nino")
}

// If con inicializacion (scope limitado)
if err := procesar(); err != nil {
    fmt.Println("Error:", err)
}

// Switch (no necesita break, solo ejecuta el primer case que coincida)
dia := "LUNES"
switch dia {
case "LUNES", "MARTES", "MIERCOLES", "JUEVES", "VIERNES":
    fmt.Println("Laboral")
case "SABADO", "DOMINGO":
    fmt.Println("Fin de semana")
default:
    fmt.Println("Desconocido")
}

// Switch sin condicion (como if-else en cadena)
hora := 15
switch {
case hora < 12:
    fmt.Println("Manana")
case hora < 18:
    fmt.Println("Tarde")
default:
    fmt.Println("Noche")
}
```

## 4. COLECCIONES ("TABLAS")
Arrays, slices y maps. Los slices son los mas usados. <3

```go
// Arrays (tamano fijo, poco usados)
var numeros [5]int = [5]int{1, 2, 3, 4, 5}
primero := numeros[0]

// Slices (tamano dinamico, los que usas el 99% del tiempo)
frutas := []string{"manzana", "pera", "banana"}
frutas = append(frutas, "uva")  // Agregar elemento
longitud := len(frutas)
subSlice := frutas[1:3]  // ["pera", "banana"]

// Maps (clave-valor, como diccionarios)
edades := map[string]int{
    "Juan": 30,
    "Ana":  25,
}
edades["Carlos"] = 35  // Agregar
edadJuan := edades["Juan"]  // 30
edadDesconocida := edades["Pedro"]  // 0 (valor por defecto)

// Verificar si existe
if edad, existe := edades["Juan"]; existe {
    fmt.Println("Juan tiene", edad, "anos")
}
```

## 5. BUCLES
Go solo tiene `for`. No hay `while` ni `for-each`, todo es `for`.

```go
// For tradicional
for i := 0; i < 5; i++ {
    fmt.Println(i)
}

// For como while
contador := 0
for contador < 3 {
    fmt.Println(contador)
    contador++
}

// For sobre slices/arrays (range)
frutas := []string{"manzana", "pera", "banana"}
for indice, valor := range frutas {
    fmt.Printf("Indice %d: %s\n", indice, valor)
}

// For sobre maps
edades := map[string]int{"Juan": 30, "Ana": 25}
for nombre, edad := range edades {
    fmt.Printf("%s tiene %d anos\n", nombre, edad)
}

// Solo valor (ignorar indice con _)
for _, fruta := range frutas {
    fmt.Println(fruta)
}

// Bucle infinito
for {
    fmt.Println("Infinito")
    break  // Salir del bucle
}
```

## 6. FUNCIONES
Bloques de codigo reutilizables. Go soporta multiples retornos.

```go
// Funcion basica con retorno
func saludar(nombre string, veces int) string {
    resultado := ""
    for i := 0; i < veces; i++ {
        resultado += "Hola " + nombre + "! "
    }
    return resultado
}

// Funcion con multiples retornos (muy comun para errores)
func dividir(a, b float64) (float64, error) {
    if b == 0 {
        return 0, fmt.Errorf("division por cero")
    }
    return a / b, nil
}

// Llamada
resultado, err := dividir(10, 2)
if err != nil {
    fmt.Println("Error:", err)
} else {
    fmt.Println("Resultado:", resultado)
}

// Named returns (retornos con nombre)
func sumar(a, b int) (resultado int) {
    resultado = a + b
    return  // return implicito
}

// Funciones variadicas (numero variable de argumentos)
func sumarTodo(numeros ...int) int {
    total := 0
    for _, n := range numeros {
        total += n
    }
    return total
}

total := sumarTodo(1, 2, 3, 4, 5)
```

## 7. MANEJO DE ERRORES
Go NO tiene try/catch. Los errores son valores que se retornan.

```go
// Funcion que retorna error
func leerArchivo(ruta string) (string, error) {
    if ruta == "" {
        return "", fmt.Errorf("ruta vacia")
    }
    // Simulacion de lectura
    return "contenido", nil
}

// Manejo clasico de errores
contenido, err := leerArchivo("archivo.txt")
if err != nil {
    fmt.Println("Error al leer:", err)
    return
}
fmt.Println("Contenido:", contenido)

// Crear errores personalizados
func validarEdad(edad int) error {
    if edad < 0 {
        return fmt.Errorf("edad no valida: %d", edad)
    }
    if edad < 18 {
        return errors.New("menor de edad")
    }
    return nil
}

// Panic y recover (solo para errores fatales, no abuses)
func funcionPeligrosa() {
    defer func() {
        if r := recover(); r != nil {
            fmt.Println("Recuperado de:", r)
        }
    }()
    
    panic("Algo muy malo paso")
}
```

## 8. STRUCTS, INTERFACES Y CONCURRENCIA
Lo que hace a Go especial. <3

```go
// Structs (como clases sin herencia)
type Usuario struct {
    Nombre string
    Edad   int
}

// Metodo asociado a un struct
func (u Usuario) Saludar() string {
    return "Hola, soy " + u.Nombre
}

// Metodo con puntero (puede modificar el struct)
func (u *Usuario) CumplirAnos() {
    u.Edad++
}

usuario := Usuario{Nombre: "Carlos", Edad: 25}
fmt.Println(usuario.Saludar())
usuario.CumplirAnos()

// Interfaces (implicitas, no necesitas declarar "implements")
type Hablador interface {
    Hablar() string
}

type Perro struct {
    Nombre string
}

func (p Perro) Hablar() string {
    return "Guau!"
}

// Perro implementa Hablador automaticamente
var h Hablador = Perro{Nombre: "Rex"}
fmt.Println(h.Hablar())

// Goroutines (concurrencia ligera)
func tarea(id int) {
    fmt.Printf("Tarea %d ejecutandose\n", id)
}

go tarea(1)  // Ejecuta en paralelo
go tarea(2)
time.Sleep(time.Second)  // Esperar (no hagas esto en produccion)

// Channels (comunicacion entre goroutines)
ch := make(chan string)

go func() {
    ch <- "mensaje"  // Enviar
}()

msg := <-ch  // Recibir
fmt.Println(msg)

// Defer (ejecuta al final de la funcion, como finally)
func leerArchivoSeguro() {
    f, _ := os.Open("archivo.txt")
    defer f.Close()  // Se cierra automaticamente al salir
    
    // Trabajar con el archivo
}
```

## 9. GENERICS (Go 1.18+)
Para funciones y structs que trabajan con cualquier tipo.

```go
// Funcion generica
func Max[T comparable](a, b T) T {
    if a > b {
        return a
    }
    return b
}

maxInt := Max(10, 20)
maxFloat := Max(3.14, 2.71)

// Struct generico
type Pila[T any] struct {
    elementos []T
}

func (p *Pila[T]) Push(elem T) {
    p.elementos = append(p.elementos, elem)
}

func (p *Pila[T]) Pop() (T, bool) {
    if len(p.elementos) == 0 {
        var zero T
        return zero, false
    }
    ultimo := p.elementos[len(p.elementos)-1]
    p.elementos = p.elementos[:len(p.elementos)-1]
    return ultimo, true
}

pilaInt := Pila[int]{}
pilaInt.Push(1)
pilaInt.Push(2)
valor, ok := pilaInt.Pop()
```

Fin del manual. A compilar y correr se ha dicho. ;)
