import 'dart:convert';

import 'package:diplomado_proyfinal/data/requests/user_request.dart';

import '../../data/requests/emergency_request.dart';

import '../remote/api_client.dart';

class HomeRepository {
  Future<String> requestMedicalAttention(EmergencyRequest request) async {
    try {
      final response = await ApiClient.postMultipart(
        endpoint: "emergencias",
        fields: request.toFields(),
        file: null,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['codigo'] == 0) {
          return data["data"];
        } else {

          throw Exception(data['mensaje']);
        }
      } else {
        throw Exception("Error de servidor ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error de servidor ${e.toString()}");
    }
  }

  Future<List<dynamic>> loadEmergencyInCourse(int idPersona) async {
    try {
      final response = await ApiClient.post(
        "emergencia/solicitudesEnCurso",
        {"id_persona": idPersona},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["data"] != null) {
          final List solicitudes = data["data"];
          return solicitudes;
        } else {
          return [];
        }

      } else {
        throw Exception("Error de servidor ${response.statusCode}");
      }

    } catch (e) {
      throw Exception("Error de servidor ${e.toString()}");
    }
  }

}
