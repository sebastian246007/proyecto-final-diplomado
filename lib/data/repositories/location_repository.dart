import 'dart:convert';


import 'package:diplomado_proyfinal/data/requests/emergency_request.dart';

import '../remote/api_client.dart';

class LocationRepository {

  Future<String> requestMedicalAttentionOtherPerson(
      EmergencyRequest request) async {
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

}