#  Paso a Paso

Aplicación móvil Android para el seguimiento de la actividad física
diaria.

## Integrantes del equipo

-   **Oscar Yael Negrete Contreras** - Matrícula: 26270284
-   **Valeria García Calderón** - Matrícula: 26270292

## Descripción general

Paso a Paso es una aplicación móvil desarrollada para dispositivos
Android que permite monitorear la actividad física diaria mediante el
conteo automático de pasos. Su objetivo es proporcionar una herramienta
sencilla para que los usuarios puedan conocer su actividad cotidiana,
establecer metas personales y consultar su progreso.

La aplicación utiliza el sensor de pasos del dispositivo para registrar
la actividad física y calcular indicadores como la distancia recorrida y
las calorías estimadas. Además, permite almacenar y consultar los
registros diarios mediante un historial.

La información de los usuarios y su actividad se administra mediante una
base de datos SQLite local, gestionada con la biblioteca Room.

## Problema o necesidad que atiende

Muchas personas realizan actividades físicas durante el día sin llevar
un registro de sus movimientos, lo que dificulta conocer su nivel de
actividad y establecer objetivos personales.

Paso a Paso busca atender esta necesidad mediante una aplicación que
automatiza el conteo de pasos y presenta información relevante sobre la
actividad física, facilitando el seguimiento de hábitos y el
cumplimiento de metas diarias.

## Funcionalidades principales

-   **Registro de usuarios:** creación de cuentas mediante datos
    personales, correo electrónico y contraseña.
-   **Inicio de sesión:** acceso mediante las credenciales registradas.
-   **Recuperación de contraseña:** restablecimiento mediante la
    validación de datos asociados a la cuenta.
-   **Conteo automático de pasos:** utilización del sensor de pasos del
    dispositivo Android.
-   **Progreso diario:** visualización de pasos acumulados y porcentaje
    de cumplimiento de la meta.
-   **Cálculo de distancia:** estimación de kilómetros recorridos según
    la cantidad de pasos y la longitud del paso.
-   **Estimación de calorías:** cálculo aproximado de calorías
    consumidas utilizando los datos físicos del usuario.
-   **Perfil de usuario:** consulta y modificación de información
    personal y objetivos diarios.
-   **Historial de actividad:** almacenamiento y consulta de registros
    diarios con filtros por periodo.
-   **Almacenamiento local:** persistencia de cuentas y registros
    mediante SQLite y Room.

## Tecnologías utilizadas

 | Tecnología | Utilización |
|---|---|
| Java | Lenguaje de programación principal. |
| Android Studio | Entorno de desarrollo integrado (IDE). |
| XML | Diseño de interfaces gráficas. |
| SQLite | Sistema de almacenamiento local. |
| Room | Biblioteca para administrar la base de datos. |
| Android SDK | Herramientas y componentes para el desarrollo Android. |
| Material Design 3 | Componentes y elementos visuales de la interfaz. |
| Gradle | Administración de dependencias y compilación del proyecto. |
| Sensor de pasos | Detección de la actividad física del usuario. |

## Requisitos previos

Para abrir y ejecutar el proyecto se necesita:

1.  Android Studio instalado.
2.  JDK compatible con la configuración de Gradle del proyecto.
3.  Android SDK correspondiente a la versión configurada en el proyecto.
4.  Un dispositivo Android compatible o un emulador.
5.  Un dispositivo con sensor de pasos para probar el conteo automático
    de actividad física.

## Instalación y ejecución

### 1. Clonar el repositorio

Abrir una terminal y ejecutar:

``` bash
git clone https://github.com/tabrismoon/Paso-a-Paso---Fenrir.git
```

### 2. Abrir el proyecto

1.  Iniciar Android Studio.
2.  Seleccionar la opción **Open**.
3.  Buscar la carpeta del proyecto clonado.
4.  Seleccionar la carpeta y esperar a que Android Studio termine de
    cargar los archivos.

### 3. Sincronizar Gradle

Una vez abierto el proyecto:

1.  Esperar a que Android Studio detecte la configuración de Gradle.
2.  Si es necesario, seleccionar **Sync Project with Gradle Files**.
3.  Esperar a que se descarguen y configuren las dependencias
    requeridas.

### 4. Compilar el proyecto

Desde Android Studio, seleccionar: **Build → Make Project**

También es posible realizar la compilación desde una terminal ubicada en
la carpeta raíz del proyecto.

En Windows:

``` bash
gradlew.bat assembleDebug
```

En Linux o macOS:

``` bash
./gradlew assembleDebug
```

### 5. Ejecutar la aplicación

1.  Conectar un dispositivo Android mediante USB o iniciar un emulador.
2.  Habilitar la depuración USB si se utiliza un dispositivo físico.
3.  Seleccionar el dispositivo de ejecución en Android Studio.
4.  Presionar el botón **Run** para instalar e iniciar la aplicación.

Para probar el conteo de pasos se recomienda utilizar un dispositivo
físico que cuente con un sensor compatible.

## Evidencias visuales

A continuación se presentan las pantallas principales de la aplicación.


### Inicio de sesión
<img width="1080" height="1920" alt="Screenshot_20261203_023123" src="https://github.com/user-attachments/assets/87ac0db0-4dfb-4fab-bd10-6db18d86c662" />

### Registro de usuario
<img width="1080" height="1920" alt="Screenshot_20261203_023306" src="https://github.com/user-attachments/assets/07bf6538-2853-4158-ae33-13ddda78db8b" />

### Recuperación de contraseña
<img width="1080" height="1920" alt="Screenshot_20261203_023201" src="https://github.com/user-attachments/assets/fc2e3bef-6210-4a99-bd0e-0cc41881c844" />

### Pantalla principal
<img width="1080" height="1920" alt="Screenshot_20261203_023332" src="https://github.com/user-attachments/assets/f1edd89b-1ef9-4400-93e1-b22402fc63ae" />

### Historial de actividad
<img width="1080" height="1920" alt="Screenshot_20261203_023349" src="https://github.com/user-attachments/assets/9e510de4-3cfc-43e3-8325-173f7dda8eb4" />

### Perfil de usuario
<img width="1080" height="1920" alt="Screenshot_20261203_023355" src="https://github.com/user-attachments/assets/1ec88b74-1790-48c4-b9c0-6cd163d0f9ea" />

### Enlace hacia prototipo en Figma
https://www.figma.com/design/KE6j3b39sM1L52U7OoLLnZ/Dispositivos?node-id=0-1&p=f&t=PquyZJzKfpK51uvD-0

## Estructura general del proyecto

La organización del proyecto se divide en los siguientes componentes:

-   `java/`: contiene las clases Java, actividades, fragmentos,
    servicios, entidades y DAO.
-   `res/layout/`: contiene los archivos XML correspondientes a las
    interfaces gráficas.
-   `res/drawable/`: almacena los recursos gráficos y elementos
    visuales.
-   `res/values/`: contiene los recursos de cadenas, colores y estilos.
-   `res/font/`: almacena las tipografías utilizadas.
-   `app/schemas/`: contiene los esquemas exportados de la base de datos
    Room.

## Almacenamiento de información

La aplicación utiliza una base de datos local denominada `pasoapaso.db`,
administrada mediante Room.

Esta base de datos está compuesta por dos tablas principales:

-   `usuarios`: almacena las cuentas y los datos personales.
-   `registros`: almacena los pasos, kilómetros y calorías estimadas de
    cada día.

Actualmente, los datos se almacenan de manera local en cada dispositivo
y no existe sincronización automática entre diferentes teléfonos.

## Estado del proyecto

**Paso a Paso** forma parte de un proyecto académico de desarrollo de
aplicaciones móviles para Android.

El proyecto integra conceptos de programación orientada a objetos,
diseño de interfaces, almacenamiento persistente, manejo de sensores y
administración de servicios en segundo plano.
