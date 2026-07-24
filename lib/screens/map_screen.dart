import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;

// Autor: Said De Oleo Reyes | Matrícula: 2024-1789
// Comentario 3: Pantalla del mapa que muestra el marcador y obtiene la ubicación al hacer clic.
class MapScreen extends StatefulWidget {
  final String nombre;
  final String apellido;
  final double latitud;
  final double longitud;

  const MapScreen({
    super.key,
    required this.nombre,
    required this.apellido,
    required this.latitud,
    required this.longitud,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Realiza geocodificación inversa simple al tocar el marcador
  Future<void> _onMarkerTapped() async {
    String ubicacion = 'Desconocida';
    try {
      final response = await http.get(
        Uri.parse(
          'https://nominatim.openstreetmap.org/reverse?lat=${widget.latitud}&lon=${widget.longitud}&format=json&accept-language=es',
        ),
        headers: {'User-Agent': 'LocateMeApp/1.0'},
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final address = data['address'];
        if (address != null) {
          ubicacion =
              address['city'] ??
              address['town'] ??
              address['county'] ??
              address['country'] ??
              data['display_name'] ??
              'Desconocida';
        } else {
          ubicacion = data['display_name'] ?? 'Desconocida';
        }
      }
    } catch (e) {
      ubicacion = 'Error al obtener ubicación';
    }

    if (!mounted) return;

    // Muestra alerta simple con los datos requeridos
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Información'),
        content: Text(
          'Nombre: ${widget.nombre} ${widget.apellido}\nUbicación: $ubicacion',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa')),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(widget.latitud, widget.longitud),
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.locateme_app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(widget.latitud, widget.longitud),
                width: 80,
                height: 80,
                child: GestureDetector(
                  onTap: _onMarkerTapped,
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
