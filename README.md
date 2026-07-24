# LocateMe

LocateMe es una aplicación móvil desarrollada en **Flutter** que permite a los usuarios visualizar una ubicación geográfica específica en un mapa interactivo. 

## Características principales

- **Ingreso de datos**: La aplicación cuenta con un formulario inicial donde el usuario puede ingresar su nombre, apellido y las coordenadas geográficas (latitud y longitud) del lugar que desea buscar.
- **Visualización en el mapa**: Utiliza OpenStreetMap para renderizar un mapa y coloca un marcador rojo exactamente en las coordenadas proporcionadas.
- **Geocodificación inversa**: Al tocar el marcador en el mapa, la aplicación hace una consulta a la API de Nominatim para obtener y mostrar de forma legible la ciudad o el país correspondiente a esas coordenadas, junto con el nombre del usuario.

## Tecnologías y Paquetes utilizados

- **[Flutter](https://flutter.dev/)**: Framework principal para el desarrollo de la interfaz en Android e iOS.
- **[flutter_map](https://pub.dev/packages/flutter_map)**: Para la implementación del mapa interactivo libre del uso de API keys privativas.
- **[http](https://pub.dev/packages/http)**: Para realizar las peticiones HTTP a la API de geocodificación de OpenStreetMap.
- **[latlong2](https://pub.dev/packages/latlong2)**: Para el manejo y cálculo de las coordenadas geográficas.

## Requisitos previos

- Tener instalado el [SDK de Flutter](https://docs.flutter.dev/get-started/install).
- Un emulador de Android/iOS configurado, o un dispositivo físico conectado con depuración USB activada.

## Instalación y ejecución

1. Clona este repositorio:
   ```bash
   git clone <url-de-tu-repositorio>
   ```
2. Navega al directorio del proyecto:
   ```bash
   cd locateme_app
   ```
3. Obtén las dependencias necesarias:
   ```bash
   flutter pub get
   ```
4. Ejecuta la aplicación:
   ```bash
   flutter run
   ```

## Notas adicionales

Asegúrate de que el dispositivo o emulador cuente con conexión a internet para que el mapa pueda cargar las imágenes (*tiles*) correctamente y para que la función de geocodificación pueda comunicarse con el servidor. En la versión compilada para Android (APK de lanzamiento), ya se ha incluido explícitamente el permiso de internet en el `AndroidManifest.xml`.


