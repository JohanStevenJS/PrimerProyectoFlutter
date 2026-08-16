E02 - Modelado de dominio y serialización

Descripción

Este proyecto implementa un pequeño dominio de gestión de membresías de un gimnasio.

El sistema permite representar una membresía asociada a un miembro, su plan y su estado actual. También permite serializar y deserializar la información mediante JSON y aplicar reglas de negocio relacionadas con el acceso y la fecha de vencimiento.

Dominio

El dominio principal está compuesto por:

Membresia: representa la membresía de un miembro.

Plan: representa el plan contratado y su precio.

EstadoMembresia: representa el estado actual de la membresía.

Activa: representa una membresía activa.

Vencida: representa una membresía vencida.

Reglas de negocio

Una membresía activa permite el acceso.

Una membresía vencida no permite el acceso.

Se pueden calcular los días restantes hasta el vencimiento.

Los datos recibidos desde JSON son validados antes de entrar al dominio.

Serialización y validación

El proyecto utiliza funciones de validación propias ubicadas en:

lib/core/json.dart

Estas funciones permiten validar:

Textos obligatorios.

Números decimales.

Fechas ISO 8601.

Objetos JSON.

Listas de textos.

Campos opcionales.

Cuando un dato no cumple las condiciones esperadas se lanza CampoInvalido, indicando el campo que produjo el error.

Decisión sobre Freezed

Se decidió utilizar Freezed para reducir el código repetitivo de la entidad Membresia.

Freezed se utiliza para generar:

Igualdad (==).

hashCode.

copyWith.

toString.

Sin embargo, se decidió mantener manualmente fromJson y toJson de Membresia.

La razón es conservar las validaciones propias del dominio y los mensajes de error mediante CampoInvalido. Al utilizar directamente el fromJson generado, algunos errores de datos inválidos producían errores de tipos de Dart menos descriptivos.

De esta manera se aprovechan las ventajas de Freezed sin perder el control sobre la validación de los datos de entrada.

Repositorio

El proyecto utiliza un repositorio para separar el dominio de la fuente de datos.

La abstracción se encuentra en el dominio y la implementación local se encarga de leer las membresías desde:

assets/data/membresias.json

Esto permite que el dominio no dependa directamente de Flutter ni de la forma concreta en que se almacenan los datos.

Pruebas

El proyecto cuenta con pruebas para verificar:

Serialización y deserialización.

Validación de campos obligatorios.

Rechazo de estados desconocidos.

Igualdad de objetos.

hashCode.

copyWith.

Reglas de acceso.

Cálculo de días para vencer.

Lectura de membresías desde el repositorio local.

Actualmente todas las pruebas pasan correctamente.

Resultado actual:

16 tests passed

Generación de código

Para generar los archivos de Freezed se utiliza:

dart run build_runner build --delete-conflicting-outputs

Los archivos generados no deben editarse manualmente.

Comandos principales

Instalar dependencias:

flutter pub get

Generar código:

dart run build_runner build --delete-conflicting-outputs

Ejecutar las pruebas:

flutter test

Analizar el proyecto:

flutter analyze

Aplicar formato:

dart format .

Assets

Los datos de ejemplo se encuentran en:

assets/data/membresias.json

El directorio está declarado como asset en pubspec.yaml.

Tecnologías

Flutter

Dart

Freezed

JSON Serializable

Build Runner