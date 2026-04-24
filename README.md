# 🎬 Series Tracker — Backend

![Node.js](https://img.shields.io/badge/Node.js-18+-339933?style=for-the-badge\&logo=node.js\&logoColor=white)
![Express](https://img.shields.io/badge/Express.js-4-black?style=for-the-badge\&logo=express\&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Supabase-4169E1?style=for-the-badge\&logo=postgresql\&logoColor=white)
![Swagger](https://img.shields.io/badge/Swagger-OpenAPI-85EA2D?style=for-the-badge\&logo=swagger\&logoColor=black)
![Render](https://img.shields.io/badge/Deploy-Render-46E3B7?style=for-the-badge\&logo=render\&logoColor=black)

Backend de **Series Tracker**, una API REST desarrollada con **Node.js**, **Express** y **PostgreSQL** mediante **Supabase**.

Este servicio administra la lógica principal de la aplicación: listar, crear, actualizar y eliminar series. Todas las respuestas se devuelven en formato **JSON** y la API cuenta con documentación mediante **Swagger / OpenAPI**.

---

## 📌 Tabla de contenido

* [🚀 Stack tecnológico](#-stack-tecnológico)
* [⚙️ Variables de entorno](#️-variables-de-entorno)
* [🧪 Ejecución local](#-ejecución-local)
* [📡 Endpoints de la API](#-endpoints-de-la-api)
* [📘 Documentación con Swagger](#-documentación-con-swagger)
* [☁️ Despliegue en Render](#️-despliegue-en-render)
* [🖼️ Captura de la aplicación](#️-captura-de-la-aplicación)
* [🏆 Challenges implementados](#-challenges-implementados)
* [💭 Reflexión](#-reflexión)
* [🔗 Relacionado](#-relacionado)

---

## 🚀 Stack tecnológico

| Capa                        | Tecnología                   |
| --------------------------- | ---------------------------- |
| 🟢 Runtime                  | Node.js >= 18                |
| ⚙️ Framework                | Express 4                    |
| 🗄️ Base de datos           | PostgreSQL mediante Supabase |
| 🔌 Cliente de base de datos | pg / node-postgres           |
| 📘 Documentación API        | Swagger UI + OpenAPI 3.0     |
| 🔄 Servidor de desarrollo   | nodemon                      |

---

## ⚙️ Variables de entorno

Para ejecutar el proyecto localmente, se debe crear un archivo `.env` a partir de `.env.example`:

```bash
cp .env.example .env
```

Luego se completan los valores correspondientes:

| Variable       | Descripción                                                        |
| -------------- | ------------------------------------------------------------------ |
| `PORT`         | Puerto en el que escucha el servidor. Por defecto: `3000`          |
| `NODE_ENV`     | Entorno de ejecución: `development` o `production`                 |
| `DATABASE_URL` | Cadena de conexión PostgreSQL obtenida desde Supabase              |
| `FRONTEND_URL` | URL del frontend                                                   |
| `CORS_ORIGIN`  | Origen permitido para CORS. Debe coincidir con la URL del frontend |

### 🔑 Obtener `DATABASE_URL` desde Supabase

1. Ingresar al [Dashboard de Supabase](https://supabase.com/dashboard).
2. Seleccionar el proyecto correspondiente.
3. Ir a **Project Settings** → **Database**.
4. Buscar la sección **Connection string**.
5. Copiar el formato **URI**.
6. Reemplazar `[YOUR-PASSWORD]` por la contraseña de la base de datos.

> [!IMPORTANT]
> La URL pública del proyecto de Supabase no es la `DATABASE_URL`.
> Se debe usar la cadena de conexión PostgreSQL.

---

## 🧪 Ejecución local

```bash
# 1. Instalar dependencias
npm install

# 2. Crear el archivo de variables de entorno
cp .env.example .env

# 3. Completar el archivo .env con DATABASE_URL y demás valores

# 4. Iniciar el servidor de desarrollo
npm run dev
```

También se puede iniciar en modo producción:

```bash
npm start
```

El servidor queda disponible en:

```txt
http://localhost:3000
```

Para verificar que la API esté funcionando:

```txt
http://localhost:3000/health
```

Respuesta esperada:

```json
{
  "status": "ok",
  "message": "Series Tracker API is running"
}
```

---

## 📡 Endpoints de la API

| Método   | Endpoint      | Descripción                          |
| -------- | ------------- | ------------------------------------ |
| `GET`    | `/health`     | Verifica que la API esté funcionando |
| `GET`    | `/series`     | Lista las series con paginación      |
| `GET`    | `/series/:id` | Obtiene una serie por UUID           |
| `POST`   | `/series`     | Crea una nueva serie                 |
| `PUT`    | `/series/:id` | Actualiza una serie existente        |
| `DELETE` | `/series/:id` | Elimina una serie                    |

### 🔍 Parámetros para `GET /series`

| Parámetro | Tipo    | Descripción                                                                                          |
| --------- | ------- | ---------------------------------------------------------------------------------------------------- |
| `page`    | integer | Número de página. Por defecto: `1`                                                                   |
| `limit`   | integer | Cantidad de resultados por página. Por defecto: `10`, máximo: `100`                                  |
| `q`       | string  | Búsqueda por título, parcial y sin distinguir mayúsculas                                             |
| `status`  | string  | Filtro por estado: `watching`, `completed`, `planned`, `dropped`                                     |
| `genre`   | string  | Filtro por género, parcial y sin distinguir mayúsculas                                               |
| `sort`    | string  | Campo para ordenar: `title`, `genre`, `status`, `rating`, `release_year`, `created_at`, `updated_at` |
| `order`   | string  | Orden de resultados: `asc` o `desc`. Por defecto: `desc`                                             |

### ✅ Ejemplo de consulta

```txt
GET /series?page=1&limit=10&q=dark&sort=rating&order=desc
```

---

## 📘 Documentación con Swagger

La documentación de la API está disponible en:

```txt
http://localhost:3000/api-docs
```

La especificación OpenAPI se encuentra en:

```txt
docs/openapi.yaml
```

---

## ☁️ Despliegue en Render

Para desplegar este backend en Render:

1. Subir la carpeta `backend/` o el repositorio completo a GitHub.
2. Entrar a [Render](https://render.com).
3. Crear un nuevo servicio desde **New** → **Web Service**.
4. Conectar el repositorio de GitHub.
5. Configurar el servicio con los siguientes valores:

| Configuración  | Valor         |
| -------------- | ------------- |
| Root Directory | `backend`     |
| Build Command  | `npm install` |
| Start Command  | `npm start`   |
| Node Version   | 18 o superior |

6. Agregar las variables de entorno en el dashboard de Render:

| Key            | Value                                                 |
| -------------- | ----------------------------------------------------- |
| `PORT`         | `3000` o el valor asignado automáticamente por Render |
| `NODE_ENV`     | `production`                                          |
| `DATABASE_URL` | Cadena de conexión PostgreSQL de Supabase             |
| `FRONTEND_URL` | URL del frontend desplegado                           |
| `CORS_ORIGIN`  | URL del frontend desplegado                           |

Ejemplo de `CORS_ORIGIN`:

```txt
https://series-tracker-frontend.onrender.com
```

7. Ejecutar el despliegue con **Deploy**.

---

## 🖼️ Captura de la aplicación

La siguiente captura muestra el frontend consumiendo correctamente los datos desde este backend y mostrando las series almacenadas en PostgreSQL mediante Supabase.

<p align="center">
  <img src="./assets/screenshot.png" alt="Captura de la aplicación funcionando" width="900">
</p>

---

## 🗄️ Base de datos

El proyecto utiliza **PostgreSQL** mediante **Supabase** como base de datos principal.

La base de datos contiene una tabla principal llamada `series`, encargada de almacenar la información de cada serie registrada en la aplicación.

### Estructura principal de la tabla

| Campo          | Tipo         | Descripción                           |
| -------------- | ------------ | ------------------------------------- |
| `id`           | UUID         | Identificador único de cada serie     |
| `title`        | TEXT         | Título de la serie                    |
| `description`  | TEXT         | Descripción breve de la serie         |
| `genre`        | TEXT         | Género de la serie                    |
| `status`       | TEXT         | Estado de seguimiento de la serie     |
| `rating`       | NUMERIC(3,1) | Calificación de la serie entre 0 y 10 |
| `image_url`    | TEXT         | URL pública de la imagen o póster     |
| `release_year` | INTEGER      | Año de estreno                        |
| `created_at`   | TIMESTAMPTZ  | Fecha de creación del registro        |
| `updated_at`   | TIMESTAMPTZ  | Fecha de última actualización         |

### Estados permitidos

El campo `status` solo acepta los siguientes valores:

```txt
watching
completed
planned
dropped
```

### Script SQL

El script para crear la base de datos se encuentra en:

```txt
database/db.sql
```

Este archivo incluye:

* Creación de la tabla `series`.
* Restricciones para validar `status`, `rating` y `release_year`.
* Trigger para actualizar automáticamente `updated_at`.
* Índices para búsqueda y ordenamiento.
* Datos de prueba para inicializar la aplicación.

### Cómo ejecutar el script en Supabase

1. Entrar al proyecto en Supabase.
2. Ir a **SQL Editor**.
3. Crear una nueva consulta.
4. Copiar el contenido de `database/db.sql`.
5. Ejecutar el script.

> Nota: el script incluye `DROP TABLE IF EXISTS series CASCADE;`, por lo que al ejecutarlo nuevamente se elimina la tabla anterior y se vuelven a insertar los datos de prueba.


## 🏆 Challenges implementados

| Estado | Challenge                                                                   |
| ------ | --------------------------------------------------------------------------- |
| ✅      | API REST completa para administrar series                                   |
| ✅      | CRUD completo: crear, leer, actualizar y eliminar series                    |
| ✅      | Conexión a una base de datos real usando PostgreSQL en Supabase             |
| ✅      | Uso de variables de entorno para proteger la configuración sensible         |
| ✅      | Configuración de CORS para permitir la comunicación con el frontend         |
| ✅      | Documentación Swagger / OpenAPI disponible desde `/api-docs`                |
| ✅      | Validaciones del lado del servidor                                          |
| ✅      | Manejo centralizado de errores en formato JSON                              |
| ✅      | Uso correcto de códigos HTTP como `200`, `201`, `204`, `400`, `404` y `500` |
| ✅      | Paginación en `GET /series` usando `page` y `limit`                         |
| ✅      | Búsqueda por título usando el parámetro `q`                                 |
| ✅      | Filtrado por estado y género usando `status` y `genre`                      |
| ✅      | Ordenamiento por campos permitidos usando `sort` y `order`                  |
| ✅      | Soporte para imágenes mediante el campo `image_url`                         |

---

## 💭 Reflexión

Para el backend se utilizó **Node.js con Express** porque permite construir una API REST de forma rápida, clara y flexible. Esta tecnología facilita separar el proyecto en rutas, controladores, middlewares, configuración y documentación, lo cual ayuda a mantener el código más ordenado.

También se utilizó **PostgreSQL mediante Supabase**, lo que permitió trabajar con una base de datos real sin tener que configurar un servidor de base de datos manualmente. Supabase facilitó la creación de la tabla, la administración de datos y la conexión desde el backend usando una cadena de conexión PostgreSQL.

Uno de los principales retos fue conectar correctamente el backend con Supabase. Para esto fue necesario usar la `DATABASE_URL` correcta, ya que la URL pública del proyecto de Supabase no sirve como cadena de conexión directa a PostgreSQL. Otro reto importante fue configurar CORS correctamente para que el frontend pudiera comunicarse con la API sin errores.

También fue necesario implementar búsqueda, filtros, paginación y ordenamiento de manera segura. Para evitar errores o riesgos en las consultas SQL, se usaron validaciones y listas de campos permitidos, especialmente en los parámetros de ordenamiento.

Sí volvería a usar esta tecnología para un proyecto similar, porque Express es sencillo de entender, se integra bien con PostgreSQL y permite construir una API funcional sin demasiada complejidad. Para proyectos pequeños o medianos, esta combinación resulta práctica, clara y suficiente.

---

## 🔗 Relacionado

* 🌐 Repositorio del frontend: [web-proyecto1-frontend](https://github.com/esteban-dlp/web-proyecto1-frontend.git)
* 📡 API del backend: [api-backend](https://web-proyecto1-backend.onrender.com/)
* 📘 Documentación Swagger: [api-swagger](https://web-proyecto1-backend.onrender.com/api-docs)
* 🚀 Deploy del frontend: [frontend-url](https://web-proyecto1-frontend.onrender.com/)

---

<p align="center">
  Desarrollado como proyecto full stack para el curso de Desarrollo Web.
</p>
