import 'dart:convert';

import 'package:diplomado_proyfinal/data/dto/emergency_institution_dto.dart';
import 'package:diplomado_proyfinal/data/remote/api_client.dart';

class EmergencyRepository {

  Future<List<EmergencyInstitutionDto>> getInstitutionsByEmergency(
      int idEmergencia) async {

    try {
      final response = await ApiClient.post(
        "institucion/obtenerInstitucionesXEmergencia",
        {
          "id_emergencia": idEmergencia.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["data"] != null) {

          final List list = data["data"];

          return list
              .map((e) => EmergencyInstitutionDto.fromJson(e))
              .toList();

        } else {
          throw Exception(data["mensaje"]);
        }

      } else {
        throw Exception("Error de servidor ${response.statusCode}");
      }

    } catch (e) {
      throw Exception("Error de servidor ${e.toString()}");
    }
  }

}