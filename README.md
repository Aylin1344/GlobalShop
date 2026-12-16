
# GlobalShop — Bases de Datos Distribuidas y Big Data

![Oracle](https://img.shields.io/badge/Oracle-F80000?logo=oracle&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![MongoDB](https://img.shields.io/badge/MongoDB-47A248?logo=mongodb&logoColor=white)
![Cassandra](https://img.shields.io/badge/Cassandra-1287B1?logo=apachecassandra&logoColor=white)
![Hadoop](https://img.shields.io/badge/Hadoop-FFCC00?logo=apachehadoop&logoColor=black)
![Java](https://img.shields.io/badge/Java-23-orange)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)

## Descripción del proyecto

GlobalShop es un proyecto académico orientado al diseño e implementación de soluciones de almacenamiento, gestión y procesamiento de datos para un sistema de comercio electrónico.

El proyecto utiliza diferentes motores de bases de datos relacionales y NoSQL, aplicando técnicas de fragmentación, procesamiento de transacciones, persistencia documental y análisis de datos mediante Big Data.

Cada tecnología cumple una función específica dentro del modelo de negocio.

## Objetivos

- Implementar técnicas de fragmentación vertical y horizontal.
- Gestionar información comercial mediante bases de datos SQL y NoSQL.
- Garantizar la integridad de los datos mediante restricciones y transacciones.
- Desarrollar una aplicación web administrativa con Oracle APEX.
- Almacenar eventos de navegación y seguimiento logístico.
- Procesar y analizar ventas regionales mediante MapReduce.
- Configurar entornos de demostración utilizando Docker.

## Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Oracle Database | Gestión comercial y fragmentación de datos |
| Oracle APEX | Aplicación web administrativa |
| PL/SQL | Procedimientos y transacciones |
| PostgreSQL | Gestión relacional y particionamiento |
| PL/pgSQL | Procedimientos almacenados |
| MongoDB | Catálogo, carritos y reseñas |
| Apache Cassandra | Eventos y seguimiento logístico |
| Apache Hadoop | Procesamiento Big Data |
| HDFS | Almacenamiento de archivos |
| YARN | Gestión de recursos |
| MapReduce | Análisis de ventas regionales |
| Java | Desarrollo del algoritmo MapReduce |
| Docker | Configuración de entornos locales |
| PowerShell y Bash | Automatización de configuraciones |

## Arquitectura conceptual

```mermaid
flowchart TD
    A[GlobalShop]
    A --> B[Oracle APEX]
    A --> C[PostgreSQL]
    A --> D[MongoDB]
    A --> E[Cassandra]
    A --> F[Hadoop]
    B --> G[Oracle Database]
    G --> H[Clientes, pedidos y pagos]
    C --> I[Fragmentación y transacciones]
    D --> J[Productos, carritos y reseñas]
    E --> K[Eventos y seguimiento de envíos]
    F --> L[HDFS y YARN]
    L --> M[MapReduce]
    M --> N[Análisis de ventas por región]
```

El diagrama representa la organización funcional de los componentes del proyecto y no implica una integración automática entre todos los motores.

## Estructura del repositorio

```text
GlobalShop/
├── Cassandra/
├── Hadoop/
├── Mongo/
├── Oracle/
├── Postgresql/
├── .gitignore
└── README.md
```

## 1. Oracle Database y Oracle APEX

Implementación de una base de datos relacional para la gestión de clientes, productos, inventario, pedidos y pagos.

### Funcionalidades

- Fragmentación vertical de clientes.
- Separación de información pública y sensible.
- Particionamiento horizontal de pedidos.
- Distribución lógica por regiones LATAM, USA y EU.
- Reconstrucción de fragmentos mediante vistas.
- Procedimientos almacenados en PL/SQL.
- Procesamiento de compras con múltiples productos.
- Validación y actualización de stock.
- Control de concurrencia.
- Manejo de transacciones y excepciones.
- Consultas y reportes administrativos.

### Aplicación Oracle APEX

Desarrollo de una interfaz web administrativa para consultar y gestionar la información comercial.

La aplicación incluye formularios, reportes, procesos, acciones dinámicas y autenticación de usuarios.

### Fragmentación vertical

La información de clientes se divide en:

- CLIENTE_PUBLICO
- CLIENTE_SENSIBLE

La reconstrucción se realiza mediante una vista que relaciona ambos fragmentos utilizando el identificador del cliente.

### Fragmentación horizontal

Los pedidos se organizan mediante particionamiento por lista:

- LATAM
- USA
- EU

### Procedimientos principales

- Registro completo de clientes.
- Procesamiento de compras con múltiples productos.

## 2. PostgreSQL

Implementación de una base de datos relacional denominada `globalshop_db`.

### Funcionalidades

- Fragmentación vertical de clientes.
- Particionamiento horizontal de pedidos.
- Procedimientos almacenados en PL/pgSQL.
- Procesamiento de estructuras JSONB.
- Cálculo automático de subtotales.
- Validación de disponibilidad de productos.
- Actualización de inventario.
- Integridad referencial.
- Manejo de excepciones.
- Scripts de pruebas de concurrencia.

### Particiones implementadas

- pedido_latam
- pedido_usa
- pedido_eu

## 3. MongoDB

Implementación de un modelo documental flexible para almacenar información complementaria del comercio electrónico.

### Colecciones

| Colección | Documentos |
|---|---:|
| productos_detalle | 21 |
| carrito | 18 |
| resenas | 24 |
| Total | 63 |

### Características

- Documentos JSON.
- Identificadores ObjectId.
- Documentos anidados.
- Arreglos de productos.
- Atributos dinámicos según la categoría.
- Gestión de estados de carritos.
- Almacenamiento de valoraciones y comentarios.

### Importación de colecciones

Requiere MongoDB y MongoDB Database Tools.

Desde la carpeta `Mongo`:

```bash
mongoimport --db globalshop --collection productos_detalle --file globalshop.productos_detalle.json --jsonArray

mongoimport --db globalshop --collection carrito --file globalshop.carrito.json --jsonArray

mongoimport --db globalshop --collection resenas --file globalshop.resenas.json --jsonArray
```

## 4. Apache Cassandra

Implementación de una base de datos NoSQL orientada al registro de eventos de navegación y seguimiento logístico.

### Configuración

- Apache Cassandra 4.1.
- Keyspace: globalshop_cassandra.
- Estrategia: SimpleStrategy.
- Factor de replicación: 1.
- Entorno local mediante Docker.

### Tablas

- eventos_navegacion
- seguimiento_envios

### Funcionalidades

- Particionamiento mediante region_id.
- Claves de partición y columnas de clustering.
- Consultas por región.
- Consultas por rangos de fechas.
- Ordenamiento cronológico de eventos.
- Historial de seguimiento de pedidos.
- Recuperación del último estado de envío.
- Diagnóstico de consultas mediante TRACING.

### Datos de demostración

- 45 eventos de navegación.
- 45 registros de seguimiento logístico.
- 90 registros en total.

## 5. Apache Hadoop y MapReduce

Implementación de un entorno Big Data pseudodistribuido para el análisis de ventas regionales.

### Componentes

- NameNode.
- DataNode.
- ResourceManager.
- NodeManager.
- HDFS.
- YARN.
- MapReduce.

### Procesamiento de datos

El programa `VentasPorRegion.java` procesa un archivo CSV de ventas, filtra los registros completados y consolida los resultados por región.

```mermaid
flowchart LR
    A[ventas.csv] --> B[HDFS]
    B --> C[Mapper]
    C --> D[Shuffle and Sort]
    D --> E[Reducer]
    E --> F[Resultados por región]
```

### Resultados esperados

| Región | Líneas de venta | Unidades | Ingresos USD |
|---|---:|---:|---:|
| EU | 11 | 19 | 4741.41 |
| LATAM | 13 | 21 | 6281.39 |
| USA | 11 | 21 | 7323.37 |
| Total | 35 | 61 | 18346.17 |

Resultados calculados a partir del conjunto de datos de demostración.

## Requisitos de ejecución

Según el componente que se desee ejecutar:

- Oracle Database y Oracle APEX.
- PostgreSQL.
- MongoDB y MongoDB Database Tools.
- Docker Desktop.
- Java compatible con Hadoop.
- PowerShell.
- Bash.

## Instalación y ejecución

### Oracle

1. Configurar un esquema de Oracle Database.
2. Ejecutar el esquema completo o los scripts individuales equivalentes, evitando duplicar objetos.
3. Cargar los datos de demostración.
4. Ejecutar las consultas y pruebas de transacciones.
5. Importar la aplicación APEX si se dispone de una exportación apta para distribución.

### PostgreSQL

1. Crear la base de datos globalshop_db.
2. Conectarse a la base de datos.
3. Ejecutar las sentencias de creación de tablas, vistas y procedimientos.
4. Ejecutar los scripts de pruebas.
5. Utilizar sesiones independientes para las pruebas de concurrencia.

### MongoDB

1. Iniciar el servicio MongoDB.
2. Importar las tres colecciones mediante mongoimport.
3. Verificar los documentos importados.

### Cassandra

1. Iniciar Docker.
2. Configurar el contenedor mediante docker_cassandra.ps1.
3. Verificar la disponibilidad del nodo.
4. Crear el keyspace y las tablas.
5. Cargar los datos de demostración.
6. Ejecutar las consultas CQL.

### Hadoop

1. Iniciar Docker.
2. Configurar el contenedor mediante docker_hadoop.ps1.
3. Configurar los servicios HDFS y YARN.
4. Cargar el archivo ventas.csv.
5. Compilar el programa Java.
6. Ejecutar el procesamiento MapReduce.
7. Consultar los resultados almacenados en HDFS.

## Seguridad e integridad de datos

- Separación de información pública y sensible.
- Restricciones de integridad referencial.
- Validación de inventario.
- Manejo de excepciones y transacciones.
- Autenticación mediante Oracle APEX.
- Uso de entornos locales de demostración.

## Alcance y limitaciones

El proyecto tiene fines académicos.

Los entornos de Cassandra y Hadoop utilizan configuraciones locales de un nodo y no representan una infraestructura distribuida de producción.

La fragmentación relacional se implementa mediante separación de tablas y particionamiento nativo.

Los componentes pueden ejecutarse de forma independiente.

## Mejoras futuras

- Integración automatizada entre motores de bases de datos.
- Implementación de clústeres de múltiples nodos.
- Incorporación de Apache Spark.
- Automatización mediante Docker Compose.
- Fortalecimiento del control de concurrencia.
- Validación de consistencia entre colecciones.
- Desarrollo de dashboards analíticos.
- Incorporación de pruebas automatizadas.

## Competencias aplicadas

- Diseño de bases de datos relacionales y NoSQL.
- Modelado y fragmentación de datos.
- Programación SQL, PL/SQL y PL/pgSQL.
- Desarrollo de aplicaciones Oracle APEX.
- Procesamiento de datos mediante MapReduce.
- Configuración de entornos Docker.
- Gestión de transacciones.
- Análisis de datos.
- Trabajo colaborativo.

## Participación en el proyecto

Proyecto desarrollado de manera grupal en el marco de la carrera de Ingeniería de Sistemas e Informática.

### Aporte individual — Aylin Cóndor Méndez

- Implementación del componente Oracle Database.
- Desarrollo de la aplicación administrativa Oracle APEX.
- Fragmentación vertical y particionamiento horizontal.
- Desarrollo de procedimientos almacenados.
- Consultas, validaciones y pruebas de transacciones.

## Contexto académico

Universidad Tecnológica del Perú — UTP

Carrera: Ingeniería de Sistemas e Informática.

Año: 2026.

Proyecto académico de bases de datos distribuidas y Big Data.
