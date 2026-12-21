# Compilador de MiniLang · Proyecto Final (Grupo 4)

**Escuela Politécnica Nacional · Facultad de Ingeniería de Sistemas**  
**Asignatura:** Compiladores y Lenguajes (ICCD422) · GR2CC · 2026-2  
**Extensión asignada (Grupo 4):** Procedimientos sin parámetros (`procedimiento nombre() { ... }`, `nombre();`, `retornar;`)

---

## Integrantes del Grupo 4

| Integrante | Usuario GitHub | Módulo principal |
| :--- | :--- | :--- |
| Danny Eduardo Anasi Nacimba | `Edhuar29` | Analizador léxico (`src/minilang.l`), repositorio, pruebas y comparación GCC/Clang |
| Samuel Esteban Robayo Morcillo | `sam-moneyec` | Analizador sintáctico (`src/minilang.y`), AST y recuperación de errores |
| Ariel Alejandro Soria Yanez | *(pendiente)* | Tabla de símbolos (`src/tabla.c`), análisis semántico y generación TAC (`src/generador.c`) |
| Melany Belen Taco Peafiel | `Melabel31` | Optimizador de TAC (`src/optimizador.c`), mediciones y presentación |

---

## Estructura del repositorio

```text
.
├── src/                # Código fuente del compilador (Flex, Bison y C) y Makefile
├── pruebas/            # Pruebas automáticas (sintaxis, ejecución, errores, optimización, grupo4 y propias)
├── mvt.py              # Máquina virtual para ejecutar el código de tres direcciones (.tac)
├── probar.py           # Script de pruebas automáticas (avance1, avance2, final 4)
├── plan.md             # Plan de trabajo y responsables por archivo
├── bitacora.md         # Bitácora semanal de aportes y commits
└── repositorio.txt     # Enlace oficial del repositorio
```

---

## Compilación y pruebas

Requisitos: Linux (o WSL), `gcc`, `make`, `flex`, `bison` (3.x) y Python 3.8+.

```bash
# Compilar desde cero
make -C src limpiar && make -C src

# Probar analizador léxico (Semana 11 · E1)
./src/mlc -p pruebas/3_errores/01_lexico.ml

# Pruebas automáticas por etapa
python3 probar.py avance1
python3 probar.py avance2
python3 probar.py final 4

# Ejecutar un programa compilado en la máquina virtual
./src/mlc programa.ml -o salida.tac
python3 mvt.py salida.tac --contar
```

---

## Documentación del equipo

- [Plan del equipo y responsables](plan.md)
- [Bitácora semanal y registro de commits](bitacora.md)
