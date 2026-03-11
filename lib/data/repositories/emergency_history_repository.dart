import 'dart:convert';
import 'package:diplomado_proyfinal/data/requests/user_request.dart';
import 'package:diplomado_proyfinal/data/util/session_manager.dart';

import '../dto/emergency_history_dto.dart';
import '../remote/api_client.dart';

class EmergencyHistoryRepository {

  Future<List<EmergencyHistoryDto>> getHistory() async {

    try {

      final user = await SessionManager.getUser();

      final request = UserRequest(
        id_persona: user!.idPersona,
      );

      final response = await ApiClient.post(
        "emergencia/obtenerHistorialPersona",
        request.toFields(),
      );

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        final List list = data["data"]["Emergencias"];

        return list
            .map((e) => EmergencyHistoryDto.fromJson(e))
            .toList();

      } else {
        throw Exception("Error servidor ${response.statusCode}");
      }

    } catch (e) {
      throw Exception("Error servidor ${e.toString()}");
    }
  }

}