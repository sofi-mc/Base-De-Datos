# Actividad 3 – Base de datos `geografia`

- **Nombre:** Ana Sofia Mena Clarete
- **Grupo:** 08
- **Integrantes del grupo:**
  - Foronda Sanchez Juan Pablo
  - Mena Clarete Ana Sofia
  - Torres Cortes Valery Nikolle

## Contenido de la entrega

| Elemento | Descripción |
|---|---|
| [actividad-3.sql](actividad-3.sql) | Contiene la solución completa siguiendo el orden de la guía: consultas, preparación común (C1 a C9) y operaciones de mantenimiento. Cada bloque está identificado mediante comentarios. |
| [evidencias/](evidencias/) | Contiene las capturas de cada pregunta y paso común, incluyendo las comprobaciones antes y después de los cambios. |

## Cómo reproducir la actividad

1. Abrir el cliente de línea de comandos de MariaDB o MySQL.
2. Importar el archivo `data_geografia.sql`, que crea la base de datos `geografia`.
3. Ejecutar los bloques del archivo `actividad-3.sql` en el orden indicado.

Para iniciar el cliente se utilizó el siguiente comando:

```bash
mysql -u root -p --default-character-set=utf8mb4
```

**Motor utilizado:** MariaDB, mediante el cliente de línea de comandos.

## Evidencias

Las siguientes capturas muestran los resultados de las preguntas y las comprobaciones realizadas en cada paso común.

| Paso / Pregunta | Descripción | Captura |
|---|---|---|
| Pregunta 1 | Tipos de división administrativa sin repetir | [pregunta-01.png](evidencias/pregunta-01.png) |
| Pregunta 2 | Ciudades de Colombia cuyo nombre comienza por «B» | [pregunta-02.png](evidencias/pregunta-02.png) |
| Paso común C1 | Columna de población estimada: antes y después | [paso-C1-antes.png](evidencias/paso-C1-antes.png), [paso-C1-despues.png](evidencias/paso-C1-despues.png) |
| Pregunta 3 | Divisiones de América con ciudades cuyo nombre comienza por «San» | [pregunta-03-1.png](evidencias/pregunta-03-1.png), [pregunta-03-2.png](evidencias/pregunta-03-2.png)  |
| Pregunta 4 | Cantidad de ciudades por división administrativa de Colombia | [pregunta-04.png](evidencias/pregunta-04.png) |
| Paso común C2 | Columna de superficie en km²: antes y después | [paso-C2-antes.png](evidencias/paso-C2-antes.png), [paso-C2-despues.png](evidencias/paso-C2-despues.png) |
| Paso común C3 | Indicador de estado activo | [paso-C3.png](evidencias/paso-C3.png) |
| Paso común C4 | Año de referencia | [paso-C4.png](evidencias/paso-C4.png) |
| Paso común C5 | Modificación del tamaño de la columna nombre | [paso-C5.png](evidencias/paso-C5.png) |
| Paso común C6 | Columna de observaciones creada y posteriormente eliminada | [paso-C6-antes.png](evidencias/paso-C6-antes.png), [paso-C6-despues.png](evidencias/paso-C6-despues.png) |
| Paso común C7 | Actualización de los datos de diez ciudades: antes y después | [paso-C7-antes.png](evidencias/paso-C7-antes.png), [paso-C7-despues.png](evidencias/paso-C7-despues.png) |
| Paso común C8 | Inserción de la división «Zona de Pruebas» | [paso-C8.png](evidencias/paso-C8.png) |
| Paso común C9 | Inserción de «Puerto Laboratorio» y «Villa Ensayo» | [paso-C9.png](evidencias/paso-C9.png) |
| Pregunta 5 | Densidad conjunta por departamento | [pregunta-05.jpeg](evidencias/pregunta-05.jpeg) |
| Pregunta 6 | Ciudades con población superior al promedio de su departamento | [pregunta-06.jpeg](evidencias/pregunta-06.jpeg) |
| Pregunta 7 | Aumento del 5 % en la población del Valle del Cauca | [pregunta-07.jpeg](evidencias/pregunta-07.jpeg) |
| Pregunta 8 | Registros afectados, eliminación y restauración en la copia de la base de datos | [pregunta-08-1.jpeg](evidencias/pregunta-08-1.jpeg), [pregunta-08-2.jpeg](evidencias/pregunta-08-2.jpeg), [pregunta-08-3.jpeg](evidencias/pregunta-08-3.jpeg) |

## Notas

- En las preguntas 3 y 8 se utilizó el criterio `LIKE 'San%'`, que selecciona los nombres que comienzan por esas tres letras. Por eso también puede incluir nombres como «Santa Marta».
- La actualización del 5 % de la pregunta 7 se ejecutó una sola vez para evitar aplicar el aumento repetidamente.
- La base de datos `geografia_copia`, utilizada en la pregunta 8, es una copia de trabajo. Los cambios se realizaron en ella y los registros se restauraron para comprobar el procedimiento. 