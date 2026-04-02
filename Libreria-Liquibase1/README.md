# Libreria Liquibase

Sistema de gestión de base de datos para una librería, desarrollado con **Liquibase**, **PostgreSQL** y **Docker**.

## Tecnologías
- Liquibase 5.0.2
- PostgreSQL 13
- Docker

## Estructura del proyecto
```
Libreria-Liquibase1/
    01_tables/         → SQLs para crear tablas
    02_views/          → SQLs para crear vistas
    03_functions/      → SQLs para funciones
    04_procedures/     → SQLs para procedimientos
    05_triggers/       → SQLs para triggers
    06_indexes/        → SQLs para índices
    07_materialized_views/ → Vistas materializadas
    08_types/          → Tipos personalizados
    09_inserts/        → SQLs para insertar datos
    10_updates/        → SQLs para actualizar datos
    11_rollbacks/      → SQLs para deshacer cambios
    db.changelog-master.yaml
    docker-compose.yml
    liquibase.properties
```

## Tablas
- autores
- editoriales
- categorias
- proveedores
- libros
- clientes
- empleados
- ventas
- detalle_ventas
- inventario

## Cómo ejecutar

1. Levantar la base de datos:
```
docker-compose up -d
```

2. Aplicar los cambios con Liquibase:
```
liquibase --defaults-file=liquibase.properties update
```

## Flujo de ramas
```
hu-01-dev → develop → qa → staging → main
```