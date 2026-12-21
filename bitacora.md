# Bitácora del Equipo · Grupo 4 (MiniLang)

## Semana 11 · E1 (Plan del equipo y analizador léxico)

| Integrante | Trabajo realizado | Commits |
| :--- | :--- | :--- |
| **Danny Eduardo Anasi Nacimba** | Creación del repositorio privado e invitación al equipo y docente; carga de estructura base y `.gitignore`; palabras reservadas base (`cadena`, `logico`, `mientras`, `imprimir`, `verdadero`, `falso`); comentarios multilínea `/* ... */` y error de comentario sin cerrar en `src/minilang.l`; estructura inicial de `plan.md`, `bitacora.md`, `repositorio.txt` y prueba de comentarios multilínea. | `dcfd157`, `afa9fb8`, `3af1ddd`, *(commit actual)* |
| **Samuel Esteban Robayo Morcillo** | *(COMPLETAR: Samuel Robayo — palabras reservadas de extensiones en `src/minilang.l` y confirmación de usuario GitHub en `plan.md`)* | *(pegar hash de commit)* |
| **Ariel Alejandro Soria Yanez** | *(COMPLETAR: Ariel Soria — reglas de cadenas `CAD` y error `cadena sin cerrar` en `src/minilang.l` y confirmación de usuario GitHub en `plan.md`)* | *(pegar hash de commit)* |
| **Melany Belen Taco Peafiel** | *(COMPLETAR: Melany Taco — operadores de 2 y 1 carácter en `src/minilang.l`, verificación de `01_lexico.ml` y confirmación de usuario GitHub en `plan.md`)* | *(pegar hash de commit)* |

---

## Declaración de uso de herramientas de Inteligencia Artificial

- **Herramientas utilizadas:** Asistente de IA (Antigravity / Gemini) para consulta de la especificación del kit, organización del cronograma del equipo, verificación de expresiones regulares de Flex (condición de arranque `%x COMENTARIO` para comentarios multilínea) y redacción de la estructura de `plan.md` y `bitacora.md`.
- **Verificación:** Todo el código en `src/minilang.l` fue revisado por los integrantes y validado con `flex` y las pruebas de errores léxicos (`pruebas/3_errores/01_lexico.ml` y `pruebas/propias/01_comentarios_y_lexico.ml`). Cada integrante comprende y puede explicar las reglas entregadas.
