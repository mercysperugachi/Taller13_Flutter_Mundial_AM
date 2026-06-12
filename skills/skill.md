Actúa como un desarrollador experto (Senior) en Flutter y arquitecturas de software. Necesito que generes la estructura base de carpetas y los archivos principales para una "Aplicación de partidos — Mundial 2026".

Requisitos técnicos estrictos:
1. Framework: Flutter.
2. Cliente HTTP: Dio (debe incluir una configuración centralizada de headers y timeouts en una capa 'core').
3. Arquitectura: Clean Architecture con Vertical Slicing. Es fundamental aplicar estrictamente Clean Architecture y evitar por completo el uso de Feature Sliced Design (FSD).
4. El feature principal se llamará 'matches'.

Instrucciones de generación:
1. Muestra un árbol de directorios de cómo debería quedar la carpeta `lib/` dividida en `core/` y `features/matches/` (con sus respectivas subcapas: domain, data y presentation).
2. Genera el código para la entidad `MatchEntity` en la capa de dominio. Debe contener los campos típicos de un partido de fútbol, pero además incluye obligatoriamente un campo opcional para resúmenes llamado exactamente `sinopsis` (verifica que la ortografía sea exactamente esta y no otra variante).
3. Genera el código del archivo `main.dart` configurando un `MaterialApp`. Para la identidad visual, implementa un `ThemeData` utilizando exclusivamente una paleta de colores en tonos rojo vino como color primario y secundario.
4. Genera el esqueleto de la capa de presentación (`home_screen.dart`) usando un `FutureBuilder` para manejar los estados de carga, error y lista vacía.

Por favor, entrega solo el código y la estructura de carpetas, sin explicaciones redundantes.