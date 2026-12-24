# Bitácora del Equipo · Grupo 4 (MiniLang)

## Semana 11 · E1 (Plan del equipo y analizador léxico)

| Integrante | Trabajo realizado | Commits |
| :--- | :--- | :--- |
| **Danny Eduardo Anasi Nacimba** | Creación del repositorio privado e invitación al equipo y docente; carga de estructura base y `.gitignore`; palabras reservadas base (`cadena`, `logico`, `mientras`, `imprimir`, `verdadero`, `falso`); comentarios multilínea `/* ... */` y error de comentario sin cerrar en `src/minilang.l`; estructura de `plan.md`, `bitacora.md`, `README.md`, `repositorio.txt`, prueba de comentarios multilínea e integración final. | `dcfd157`, `afa9fb8`, `3af1ddd`, `97939cb`, `b3b8400`, `c2747b5` |
| **Samuel Esteban Robayo Morcillo** | Palabras reservadas de extensiones en `src/minilang.l` y confirmación en `plan.md`. | `5e67c6f`, `098f70b` |
| **Ariel Alejandro Soria Yanez** | Reglas de cadenas (`CAD`) y error de cadena sin cerrar en `src/minilang.l` y confirmación en `plan.md`. | `599ee87`, `86d173e`, `6f81c67` |
| **Melany Belen Taco Peafiel** | Operadores de dos y un carácter en `src/minilang.l` y confirmación en `plan.md`. | `2cb391e`, `65a4087`, `39106fb`, `d914288` |

## Semana 12 · E2 (Analizador sintáctico y árbol · Avance 1)

| Integrante | Trabajo realizado | Commits |
| :--- | :--- | :--- |
| **Danny Eduardo Anasi Nacimba** | Declaración de no terminales `%type`, operadores aritméticos y relacionales (`-`, `*`, `/`, `%`, `<`, `>`, `<=`, `>=`, `==`, `!=`) en `src/minilang.y`, resolución de conflictos, integración final y verificación de `avance1`. | `ab4a2b5`, `a8dbfa4` |
| **Samuel Esteban Robayo Morcillo** | Reglas de `bloque`, `asignacion`, `sent_si` (con `sino` y `sino si`) y `sent_mientras` en `src/minilang.y` (subido junto con los commits de Ariel Soria). | `20c7cfe`, `c7dcce7` |
| **Ariel Alejandro Soria Yanez** | Operadores lógicos (`&&`, `||`), unarios (`!`, `-`), paréntesis y literales `CAD`/`BOOL` en `src/minilang.y` (integración conjunta con Samuel Robayo). | `20c7cfe`, `c7dcce7` |
| **Melany Belen Taco Peafiel** | Reglas `sent_imprimir`, `lista_expr` y recuperación básica `error ';'` en `src/minilang.y`. | `c958c68`, `bfe4f57` |

---

## Declaración de uso de herramientas de Inteligencia Artificial

- **Herramienta utilizada:** Gemini, usada para consulta de información general sobre el trabajo, dudas puntuales sobre el funcionamiento de Flex/Bison y organización de la entrega.
- **Verificación:** Todo el código en `src/minilang.l` y `src/minilang.y` fue implementado y revisado por los integrantes del grupo y validado con `bison -Wall`, `-a` y `python3 probar.py avance1`. Cada integrante comprende y puede explicar las reglas entregadas.
