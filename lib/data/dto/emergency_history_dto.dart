class EmergencyHistoryDto {

  final int idEmergencia;
  final String nroSolicitud;
  final String fecha;
  final String direccion;
  final String estado;
  final int cantidadAceptados;
  final int cantidadFinalizados;

  EmergencyHistoryDto({
    required this.idEmergencia,
    required this.nroSolicitud,
    required this.fecha,
    required this.direccion,
    required this.estado,
    required this.cantidadAceptados,
    required this.cantidadFinalizados,
  });

  factory EmergencyHistoryDto.fromJson(Map<String, dynamic> json) {

    return EmergencyHistoryDto(
      idEmergencia: json["id_emergencia"],
      nroSolicitud: json["nro_solicitud"],
      fecha: json["fecha"],
      direccion: json["direccion"],
      estado: json["estado"],
      cantidadAceptados: json["cantidad_aceptados"] ?? 0,
      cantidadFinalizados: json["cantidad_finalizados"] ?? 0,
    );
  }

}