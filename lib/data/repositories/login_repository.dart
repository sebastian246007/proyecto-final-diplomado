import 'dart:convert';

import 'package:diplomado_proyfinal/data/dto/login_dto.dart';
import 'package:diplomado_proyfinal/data/remote/api_client.dart';
import '../../data/requests/login_request.dart';

class LoginRepository {

  Future<LoginDto> login(LoginRequest request) async {
    try {
      final response = await ApiClient.post(
        "persona/login",
        request.toFields(),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["data"] != null) {
          return LoginDto.fromJson(data["data"]);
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