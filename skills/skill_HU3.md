Actúa como un desarrollador Flutter. Necesito crear una nueva pantalla llamada `match_detail_screen.dart` y conectarla.
Requisitos:
1. En el `home_screen.dart`, al tocar la tarjeta de un partido, implementa `Navigator.push` para navegar a la nueva pantalla pasando el ID del partido seleccionado.
2. En `match_detail_screen.dart`, muestra la información completa: nombres de equipos, marcador o 'vs', estadio, fase, y convierte la fecha/hora del partido a la hora local del dispositivo.
3. Lógica condicional estricta: Si el partido corresponde a una fase eliminatoria y no tiene un grupo definido, el campo de 'grupo' no debe mostrarse en pantalla en absoluto (no dejes espacios en blanco ni generes errores).
4. El botón de retroceso en el AppBar (rojo vino) debe regresar al Home manteniendo la lista y fecha que el usuario tenía antes de entrar al detalle. Si decides agregar un texto descriptivo, asegúrate de nombrar la variable o campo visual como 'sinopsis'.