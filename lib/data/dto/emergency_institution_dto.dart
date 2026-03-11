class EmergencyInstitutionDto {
  final int id;
  final String mensaje;
  final String estado;
  final String fecha;
  final int idInstitucion;
  final String institucionNombre;
  final String institucionDireccion;
  final String institucionTelefono;
  final String institucionLatitud;
  final String institucionLongitud;
  final String institucionTipo;
  final String notificacionNombre;
  final String notificacionColor;

  EmergencyInstitutionDto({
    required this.id,
    required this.mensaje,
    required this.estado,
    required this.fecha,
    required this.idInstitucion,
    required this.institucionNombre,
    required this.institucionDireccion,
    required this.institucionTelefono,
    required this.institucionLatitud,
    required this.institucionLongitud,
    required this.institucionTipo,
    required this.notificacionNombre,
    required this.notificacionColor,
  });

  factory EmergencyInstitutionDto.fromJson(Map<String, dynamic> json) {
    return EmergencyInstitutionDto(
      id: json["id"],
      mensaje: json["mensaje"] ,
      estado: json["estado"] ,
      fecha: json["fecha"] ,
      idInstitucion: json["id_institucion"],
      institucionNombre: json["institucion_nombre"] ,
      institucionDireccion: json["institucion_direccion"] ,
      institucionTelefono: json["institucion_telefono"] ,
      institucionLatitud: json["institucion_latitud"] ,
      institucionLongitud: json["institucion_longitud"] ,
      institucionTipo: json["institucion_tipo"] ,
      notificacionNombre: json["notificacion_nombre"] ,
      notificacionColor: json["notificacion_color"] ,
    );
  }
}