class UserRequest {

  final int id_persona;

  UserRequest({required this.id_persona});

  Map<String, dynamic> toFields() {
    return {
      "id_persona": id_persona,
    };
  }
}