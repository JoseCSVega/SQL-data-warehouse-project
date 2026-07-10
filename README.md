# SQL Data Warehouse Project

Este proyecto tiene como objetivo construir un data warehouse en SQL Server siguiendo un proceso ETL organizado en tres capas: Bronze, Silver y Gold. La idea es centralizar, limpiar, transformar y modelar los datos para que puedan ser utilizados en reportes, análisis y toma de decisiones.

## Objetivo

Implementar una arquitectura de data warehouse capaz de:

- Ingestar datos desde fuentes operacionales o archivos planos.
- Almacenar los datos en una estructura escalable y mantenible.
- Aplicar transformaciones progresivas para mejorar la calidad de los datos.
- Entregar modelos analíticos listos para BI.

## Arquitectura propuesta

El flujo de datos se organiza de la siguiente manera:

1. Bronze
   - Capa de ingestión inicial.
   - Se almacenan los datos tal como llegan desde la fuente.
   - Se preserva la trazabilidad y la información cruda.

2. Silver
   - Capa de limpieza y estandarización.
   - Se corrigen inconsistencias, duplicados y formatos.
   - Se crean tablas más limpias y preparadas para análisis.

3. Gold
   - Capa de negocio y reporting.
   - Se generan modelos analíticos, marts o vistas orientadas a consultas BI.
   - Se exponen indicadores y métricas de alto valor.

## Tecnologías sugeridas

- SQL Server Database Engine
- SQL Server Management Studio (SSMS)
- T-SQL para creación de tablas, vistas, procedimientos almacenados y ETL
- Opcionalmente: SSIS, Azure Data Factory, Power BI o dbt para automatización y visualización

## Estructura del repositorio

- datasets/: archivos fuente o muestras de datos
- docs/: documentación técnica, diagramas y reglas de negocio
- scrips/: scripts SQL para creación de esquemas, tablas y procesos ETL
- tests/: pruebas de calidad de datos y validaciones

## Flujo ETL propuesto

1. Cargar los datos crudos en la capa Bronze.
2. Validar, normalizar y transformar los datos en la capa Silver.
3. Construir modelos analíticos en la capa Gold.
4. Ejecutar pruebas de calidad y asegurar la consistencia de los datos.

## Esquema de ejemplo

Un modelo típico para este tipo de proyecto podría incluir:

- Tablas de origen en Bronze
- Dimensiones y hechos en Silver
- Vistas o tablas de negocio en Gold

Ejemplo conceptual:

- Bronze: ventas_raw, clientes_raw, productos_raw
- Silver: dim_clientes, dim_productos, fact_ventas
- Gold: ventas_por_mes, clientes_activos, top_productos

## Requisitos previos

Para trabajar con este proyecto se recomienda:

- SQL Server instalado y configurado
- SSMS o una herramienta equivalente
- Conexión a una base de datos de desarrollo
- Datos de prueba o archivos de ejemplo en la carpeta datasets

## Cómo comenzar

1. Crear una base de datos en SQL Server.
2. Ejecutar los scripts de creación de estructuras en la carpeta scrips.
3. Cargar los datos en la capa Bronze.
4. Ejecutar las transformaciones hacia Silver y Gold.
5. Validar resultados con pruebas en la carpeta tests.

## Notas

Este README sirve como punto de partida para el proyecto. A medida que avance la implementación, se pueden incorporar detalles más específicos como:

- Modelado dimensional
- Reglas de negocio
- Procedimientos de carga incremental
- Automatización de jobs
- Documentación de calidad de datos

## Contribución

Las mejoras, scripts y documentación adicional son bienvenidas. El objetivo es convertir este repositorio en una base sólida para un data warehouse reproducible y escalable.
