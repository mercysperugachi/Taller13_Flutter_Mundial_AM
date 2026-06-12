Actúa como un desarrollador Flutter. Necesito actualizar el `home_screen.dart` existente para implementar un filtro por fecha mediante un `DatePicker`.
Requisitos estrictos:
1. Agrega un ícono de calendario en el `AppBar` que abra el `DatePicker`.
2. Limita el rango seleccionable obligatoriamente: `firstDate` debe ser 11 de junio de 2026 y `lastDate` debe ser 19 de julio de 2026. Las fechas fuera de este rango deben estar deshabilitadas.
3. Si el usuario selecciona una fecha válida, la pantalla debe realizar una nueva llamada a la API y el `FutureBuilder` debe actualizar la lista de partidos[cite: 14]. Si no hay partidos, debe reusar el mensaje 'No hay partidos del Mundial en esta fecha'.
4. Si el usuario cierra el DatePicker sin seleccionar nada, mantén la fecha y la lista anterior intactas.
El DatePicker debe respetar la temática rojo vino de la aplicación.