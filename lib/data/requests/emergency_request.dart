import 'dart:io';

class EmergencyRequest {
  final File? imageAccidente;
  final String latitud;
  final String longitud;
  final String? mensaje;
  final String? direccion;
  final bool esFamiliar = true;
  final int idPersonaAccidente;
  final int idPersonaSolicitud;

  EmergencyRequest({
    this.imageAccidente,
    required this.latitud,
    required this.longitud,
    this.mensaje,
    this.direccion,
    required this.idPersonaAccidente,
    required this.idPersonaSolicitud,
  });

  Map<String, String> toFields() {
    return {
      "latitud": latitud,
      "longitud": longitud,
      "mensaje": ?mensaje,
      "direccion": ?direccion,
      "es_familiar": esFamiliar ? "1" : "0",
      "id_persona_accidente": idPersonaAccidente.toString(),
      "id_persona_solicitud": idPersonaSolicitud.toString(),
    };
  }
}
