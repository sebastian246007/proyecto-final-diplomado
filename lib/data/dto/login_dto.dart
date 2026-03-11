class LoginDto {

final int idPersona;
final String nombre_completo;
final String telefono;
final String email;
final String direccion;


LoginDto({
  required this.idPersona,
  required this.nombre_completo,
  required this.telefono,
  required this.email,
  required this.direccion,

});

factory LoginDto.fromJson(Map<String, dynamic> json) {
  return LoginDto(
    idPersona: json["idPersona"] ?? 0,
    nombre_completo: json["nombre_completo"] ?? "",
    telefono: json["telefono"] ?? "",
    email: json["email"] ?? "",
    direccion: json["direccion"] ?? "",
  );
}

Map<String, dynamic> toFields() {
  return {
    "idPersona": idPersona,
    "nombre_completo": nombre_completo,
    "telefono": telefono,
    "email": email,
    "direccion": direccion,
  };
}

}