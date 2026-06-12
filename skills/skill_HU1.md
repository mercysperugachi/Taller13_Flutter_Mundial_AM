Actúa como un desarrollador Flutter experto en Clean Architecture. Necesito implementar la pantalla principal (`home_screen.dart`) que cumpla con los siguientes criterios de aceptación:
1. Usa un `FutureBuilder` para manejar la carga de los partidos del día actual.
2. Mientras carga, muestra un indicador circular en el centro.
3. Si la API falla, muestra un mensaje de error descriptivo en pantalla.
4. Si la llamada es exitosa pero la lista está vacía, muestra exactamente el mensaje: 'No hay partidos del Mundial en esta fecha'.
5. Si hay datos, renderiza un `ListView.builder` con tarjetas (Cards) que muestren: equipos local y visitante, marcador (o 'vs' si no ha comenzado), y estadio o fase.
Aplica un diseño elegante utilizando la paleta de colores rojo vino para mantener la coherencia visual. Entregame solo el código de la capa de presentación.