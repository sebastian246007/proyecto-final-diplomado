import 'package:diplomado_proyfinal/data/requests/user_request.dart';
import 'package:diplomado_proyfinal/data/util/session_manager.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/home_repository.dart';
import '../../data/requests/emergency_request.dart';

class HomeViewmodel extends ChangeNotifier {
  final HomeRepository repository;

  HomeViewmodel(this.repository);

  bool isLoading = false;
  String? errorMessage;
  List<dynamic> emergenciesInCourse = [];
  int emergencyInCourseCount = 0;

  Future<String?> requestMedicalAttention(EmergencyRequest request) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final result = await repository.requestMedicalAttention(request);

      return result;
    } catch (e) {
      final message = e.toString();

      errorMessage = message;
      return errorMessage;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadEmergencyInCourse() async {

    try {

      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final user = await SessionManager.getUser();

      final result =
      await repository.loadEmergencyInCourse(user!.idPersona);

      emergenciesInCourse = result;
      emergencyInCourseCount = result.length;

    } catch (e) {

      errorMessage = e.toString();

    } finally {

      isLoading = false;
      notifyListeners();

    }
  }

}
