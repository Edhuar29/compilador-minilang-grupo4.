# Plan del Proyecto Final · Compilador de MiniLang (Grupo 4)

- **Asignatura:** Compiladores y Lenguajes (ICCD422) · GR2CC · 2026-2
- **Grupo:** Grupo 4
- **Repositorio privado:** https://github.com/Edhuar29/compilador-minilang-grupo4.
- **Extensión asignada (Grupo 4):** Procedimientos sin parámetros (`procedimiento nombre() { ... }`, `nombre();`, `retornar;`)
- **Coordinación de la extensión:** Ariel Alejandro Soria Yanez (semántica y TAC) y Samuel Esteban Robayo Morcillo (gramática y AST)

---

## 1. Integrantes del Grupo 4

| N.º | Apellidos y Nombres | Usuario GitHub | Rol principal |
| :---: | :--- | :--- | :--- |
| 1 | Danny Eduardo Anasi Nacimba | `Edhuar29` | Analizador léxico, repositorio, pruebas y comparación GCC/Clang |
| 2 | Samuel Esteban Robayo Morcillo | `sam-moneyec` | Analizador sintáctico, AST y recuperación de errores |
<<<<<<< HEAD
| 3 | Ariel Alejandro Soria Yanez | `ArielSoria10` | Tabla de símbolos, análisis semántico y generación de TAC |
| 4 | Melany Belen Taco Peafiel | *(COMPLETAR: Melany Taco)* | Optimizador de TAC, mediciones `--contar` y presentación |
=======
| 3 | Ariel Alejandro Soria Yanez | *(COMPLETAR: Ariel Soria)* | Tabla de símbolos, análisis semántico y generación de TAC |
| 4 | Melany Belen Taco Peafiel | `Melabel31` | Optimizador de TAC, mediciones `--contar` y presentación |
>>>>>>> c2747b54f4575637b5331a75255636522e95f3b3

---

## 2. Responsables por archivo del compilador

| Archivo | Responsable principal | Apoyo | Descripción |
| :--- | :--- | :--- | :--- |
| `src/minilang.l` | Danny Eduardo Anasi Nacimba | Samuel Robayo, Ariel Soria, Melany Taco | Analizador léxico (Flex): comentarios `//` y `/* ... */`, palabras reservadas, identificadores, números, cadenas, operadores y errores léxicos |
| `src/minilang.y` | Samuel Esteban Robayo Morcillo | Danny Eduardo Anasi Nacimba | Analizador sintáctico (Bison): gramática sin conflictos, construcción del AST, extensión de procedimientos y recuperación de errores (`error`) |
| `src/tabla.c` | Ariel Alejandro Soria Yanez | Samuel Esteban Robayo Morcillo | Tabla de símbolos con pila de ámbitos, nombres únicos (`x@2`) y procedimientos |
| `src/generador.c` | Ariel Alejandro Soria Yanez | Melany Belen Taco Peafiel | Análisis semántico (tipos y ámbitos), generación de código de tres direcciones con cortocircuito y soporte de `procedimiento` / `llamar` / `retornar` |
| `src/optimizador.c` | Melany Belen Taco Peafiel | Danny Eduardo Anasi Nacimba | Plegado y propagación de constantes/copias, simplificaciones algebraicas, saltos constantes y eliminación de código muerto |

---

## 3. Plan de entregas (Semanas 11 a 16)

- **Semana 11 (E1):** Repositorio privado con docente invitado, `plan.md`, `bitacora.md` y `src/minilang.l` completo.
- **Semana 12 (E2 · Avance 1):** `src/minilang.y` completo sin conflictos en Bison (`probar.py avance1`).
- **Semana 13 (E3):** `src/tabla.c` (`-s`) y núcleo de `src/generador.c` (expresiones, `si`, `mientras`, cortocircuito).
- **Semana 14 (E4 · Avance 2):** Semántico completo (`probar.py avance2`) y `src/optimizador.c` (`-O`).
- **Semana 15 (E5):** Recuperación de errores sintácticos, extensión del Grupo 4 (`procedimiento`, llamadas y `retornar`), 5 programas en `pruebas/propias/` y borrador del informe.
- **Semana 16 (E6):** Comparación con GCC/Clang, informe técnico final PDF, diapositivas PDF y exposición (Sesión 2).
