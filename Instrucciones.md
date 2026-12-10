# Final (SIMULACRO 3)

> Simulacro de práctica con la misma estructura que los finales de la materia.
> Los datos de `data_raw` son **simulados**: los valores son inventados, pero
> tienen el tipo de dificultades que aparecen en los datos reales.

## Indicaciones generales

1.  El examen es individual.
2.  Debes completar el examen en un máximo de 120 minutos.
3.  Podés utilizar cualquier libro, recurso en línea o código antiguo
    durante este examen, pero **no** puedes comunicarte con ninguna persona
    que no sean tus docentes.
4.  Debes usar las funciones que vimos en clase, en el libro de la
    materia y en los ejercicios, siguiendo los consejos vistos en clase.
5.  Si usás funciones que **no vimos en clase o en el libro**, agregá antes
    del chunk de código una breve explicación de por qué las elegiste
    (por ejemplo, por qué son una mejor opción que las vistas en clase y el link
    del recurso de donde las obtuviste).
6.  Si usaste un LLM para generar alguna parte del código, incorporá el link a
    la sesión correspondiente (todos los LLMs permiten compartir sus chats y sesiones).

## Instrucciones para trabajar

1.  Vamos a utilizar GitHub para manejar el examen.
2.  Abrí el proyecto de RStudio y seguí las instrucciones en este archivo.
3.  Tendrás que *hacer commit y push para que tus cambios sean enviados a
    GitHub.* Te sugerimos hacer commits con cambios pequeños
    (en vez de 1 único commit al final) ya que esto *es parte de lo que
    evaluamos*.
4.  Copiá el SHA del último commit.

## Instrucciones para completar ESTE examen final

El objetivo es analizar el turismo interno en Argentina: la cantidad de
viajeros hospedados en cada región y la oferta hotelera disponible.

El paquete está sin terminar. Tiene dos funciones sin tests y sin un
manejo de errores adecuado (una de ellas ni siquiera calcula bien). Además su
documentación es muy pobre y le faltan los conjuntos de datos para dar una
mejor experiencia de usuario.

Para aprobar este examen final, debés completar los siguientes
ejercicios dentro de este paquete:

### Ejercicio 1: Conjuntos de datos

Generar los **dos** conjuntos de datos que se incorporarán al paquete. En la
carpeta `data_raw` tenés dos archivos CSV:

-   `viajeros.csv`: una fila por mes y una columna por región, con la cantidad
    de viajeros hospedados. Prestá atención al símbolo que separa las columnas
    y al encoding del archivo (`"latin1"`): si no lo indicás, los acentos se
    van a ver con símbolos extraños.
-   `establecimientos.csv`: una fila por región y año, con la cantidad de
    establecimientos hoteleros, las plazas disponibles y la tasa de ocupación.

Tengan en cuenta las siguientes indicaciones:

1.1. Generar el dataset `viajeros` en formato **largo** (una fila por mes y
región), con estas columnas, nombres y tipos:

* `fecha`: Primer día del mes (fecha)
* `region`: Región turística (texto)
* `viajeros`: Cantidad de viajeros hospedados (numérico entero)

En la columna `region`, la región `"CABA"` debe llamarse
`"Ciudad de Buenos Aires"`. Los datos faltantes deben quedar como `NA`:
revisá en qué meses ocurren y dejá un comentario en el código.

1.2. Generar el dataset `establecimientos` con estas columnas, nombres y tipos:

* `region`: Región turística (texto)
* `anio`: Año (numérico entero)
* `establecimientos`: Cantidad de establecimientos hoteleros (numérico entero)
* `plazas`: Cantidad de plazas disponibles (numérico entero)
* `tasa_ocupacion`: Tasa de ocupación en porcentaje (numérico decimal, por
  ejemplo `48.7`)

Los nombres de las regiones deben ser **exactamente los mismos** que en el
dataset `viajeros` (el archivo original los escribe distinto, revisalos y
recodificalos).

1.3. Guardá el código que usaste para procesar los datos en el archivo
`data_raw/proceso_datos.R`. Ese código debe terminar agregando ambos datasets
al paquete.

1.4. Documentá los dos datasets en un archivo llamado `data.R`. Incluí la
descripción de cada columna y la fuente.

### Ejercicio 2: Funciones

2.1. Modificar la función `variacion_interanual()` para arreglar los cuatro
problemas mencionados en los comentarios del archivo donde se encuentra definida.

2.2. Modernizar el manejo de errores de la función `ranking_regiones()`.

2.3. Escribir tests para las 2 funciones. Cada función debe tener al
menos 2 expectativas de diferente tipo.

### Ejercicio 3: Documentación

3.1. Completar la documentación de todas las funciones.

3.2. Agregar o arreglar ejemplos de uso en todas las funciones. Alguno de los
ejemplos debe utilizar los conjuntos de datos del paquete.

3.3. **Completar el código faltante en la viñeta del paquete
(`vignettes/turismo.Rmd`) de acuerdo a la explicación de los ejemplos
presentes en el archivo.**

3.4. Agregar y completar el archivo README con instrucciones de
instalación, y un ejemplo rápido de cada función utilizando uno de los
conjuntos de datos creados.

### Ejercicio 4: Paquete

4.1. Completar el archivo DESCRIPTION del paquete siguiendo las buenas
prácticas vistas en la materia (incluyendo las dependencias y la licencia).

4.2. Asegurarse de que el paquete pase todas las revisiones de R CMD check
**sin errores, warnings o notas**.

4.3. Agrega un GitHub Action que permita chequear los R CMD Check cuando envíes
cambios a tu repositorio remoto y completa el README con la etiqueta
correspondiente.

4.4. Entregar el paquete completo con todas las modificaciones
realizadas. El paquete debe estar listo para ser instalado y utilizado
por otros usuarios. Asegurarse de que todas las funciones, tests y
documentación estén correctamente escritos y funcionando.
