# MANUAL DE BOLSILLO: PYTHON 2026

Aqui tienes lo esencial. Directo al grano, sin relleno. ;)

## 1. VARIABLES Y TIPOS DE DATOS
Python es de tipado dinamico, pero en 2026 usamos type hints para no morir en el intento.

```python
entero: int = 42
decimal: float = 3.14
texto: str = "Hola mundo"
booleano: bool = True
nulo: None = None
```

## 2. OPERADORES Y COMPARACIONES
Para tomar decisiones y hacer matematicas basicas.

```python
# Aritmeticos
suma = 5 + 5
modulo = 10 % 3  # Devuelve el residuo (1)

# Comparacion (Devuelven booleanos)
igual = (5 == 5)
distinto = (5 != 3)
mayor = (10 > 5)
menor_igual = (10 <= 10)

# Logicos
resultado = (True and False) or (not False)
```

## 3. ESTRUCTURAS DE CONTROL (IF / ELSE / MATCH)
El clasico if/else, mas el pattern matching que ya es estandar absoluto. XD

```python
edad = 18

if edad >= 18:
    print("Mayor de edad")
elif edad > 12:
    print("Adolescente")
else:
    print("Nino")

# Pattern Matching (Estandar desde hace anos)
comando = "salir"
match comando:
    case "iniciar":
        print("Arrancando...")
    case "salir":
        print("Adios")
    case _:
        print("Comando no valido")
```

## 4. COLECCIONES ("TABLAS")
Donde guardas y estructuras tus datos. <3

```python
# Listas (Ordenadas, mutables)
frutas = ["manzana", "pera", "banana"]
frutas.append("uva")
primera = frutas[0]

# Diccionarios (Clave-valor, como tablas JSON)
usuario = {"nombre": "Juan", "edad": 30}
usuario["email"] = "juan@test.com"
nombre = usuario.get("nombre", "Desconocido")

# Tuplas (Ordenadas, inmutables, mas rapidas)
coordenadas = (10.5, 20.1)

# Conjuntos (Unicos, desordenados)
unicos = {1, 2, 2, 3}  # Resultado: {1, 2, 3}
```

## 5. BUCLES
Para repetir cosas sin volverte loco.

```python
# For loop (Iterar sobre colecciones)
for fruta in frutas:
    print(fruta)

# For con rango
for i in range(5):
    print(i)  # 0, 1, 2, 3, 4

# While loop
contador = 0
while contador < 3:
    print(contador)
    contador += 1
```

## 6. FUNCIONES
Bloques de codigo reutilizables. Usa type hints, en serio. :-O

```python
def saludar(nombre: str, veces: int = 1) -> str:
    return f"Hola {nombre}! " * veces

mensaje = saludar("Ana", 2)
print(mensaje)

# Funciones con argumentos variables
def sumar_todo(*args: int) -> int:
    return sum(args)

total = sumar_todo(1, 2, 3, 4)
```

## 7. MANEJO DE ERRORES
Porque el codigo nunca falla... hasta que falla. XD

```python
try:
    resultado = 10 / 0
except ZeroDivisionError as e:
    print(f"Error capturado: {e}")
except Exception as e:
    print(f"Error inesperado: {e}")
finally:
    print("Esto se ejecuta siempre, haya error o no")
```

## 8. HERRAMIENTAS DEL DIA A DIA
Lo que usas el 90% del tiempo para manipular datos.

```python
nombre = "Carlos"
edad = 25

# F-strings (Interpolacion de variables)
texto = f"Me llamo {nombre} y tengo {edad} anos."

# Metodos de string
print(nombre.upper())      # CARLOS
print("  hola  ".strip())  # "hola" (quita espacios)

# List comprehensions (Comprension de listas)
# Crea listas en una sola linea
cuadrados = [x**2 for x in range(5)]  # [0, 1, 4, 9, 16]

# Filtrar con comprension
pares = [x for x in range(10) if x % 2 == 0]
```

Ya sabes hacer un hola mundo, mañana quiero una base de datos en python y un kernel. ;)
