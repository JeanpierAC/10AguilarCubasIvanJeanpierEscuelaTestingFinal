#  Proyecto de Pruebas Automatizadas con Karate – Swagger Petstore API

##  Descripción General

Este proyecto contiene un conjunto de pruebas automatizadas para la API pública **Swagger Petstore**, desarrolladas utilizando el framework **Karate** junto con **Maven** y **JUnit 5**.

Las pruebas cubren los principales endpoints de los módulos:

-  **User**
-  **Store**

Se validan flujos funcionales (Happy Path) y escenarios negativos (Unhappy Path), aplicando buenas prácticas como uso de tags, generación dinámica de datos y reutilización de lógica mediante helpers.

##  Tecnologías Utilizadas

- Java 17
- Apache Maven
- Karate Framework 1.5.0
- JUnit 5
- IntelliJ IDEA
- Git

---

## 1️. Prerrequisitos

Antes de ejecutar las pruebas, asegúrate de tener instalado y configurado lo siguiente:

### Java 17
El proyecto está configurado para ejecutarse con Java 17.

Verificar instalación:

```bash
java -version
```
Verificar instalación:

```bash
mvn -version
```
### Variables de Entorno

Debe configurarse correctamente:

JAVA_HOME → Directorio de instalación del JDK 17

M2_HOME → Directorio de instalación de Maven

Además, asegúrate de que las carpetas bin de Java y Maven estén agregadas al Path del sistema operativo.
---
## 2. Estructura del Proyecto

2.1 Estructura del Proyecto

```text
myProject
├── src/test/java/examples
│   ├── jsonData      
│   ├── runners       
│   ├── user          
│   ├── store         
│   ├── utils         
│   ├── karate-config.js
│   └── logback-test.xml
├── pom.xml
├── .gitignore
└── README.md
```

## 3. Organización por Tags

Las pruebas están organizadas mediante etiquetas para facilitar ejecuciones selectivas:

| Tag | Descripción |
|------|-------------|
| `@regression` | Ejecuta todos los escenarios |
| `@smoke` | Casos críticos principales |
| `@happypath` | Escenarios exitosos |
| `@unhappypath` | Escenarios negativos |
| `@crud` | Operaciones Create, Read, Update, Delete |
| `@auth` | Escenarios de autenticación |
| `@bulk` | Creación masiva |

## 4. Ejecución de las Pruebas 

Todas las pruebas deben ejecutarse desde la raíz del proyecto.

### Ejecutar todas las pruebas

```bash
mvn clean test
```

### Ejecutar por módulo
```bash
mvn clean test -Dtest=UsersRunner
mvn clean test -Dtest=StoreRunner
```

### Ejecutar por tipo de escenario (tags)
```bash
mvn clean test -Dkarate.options="--tags @happypath"
mvn clean test -Dkarate.options="--tags @unhappypath"
mvn clean test -Dkarate.options="--tags @smoke"
```
### Ejecutar módulo + tag específico
```bash
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @regression"
```




