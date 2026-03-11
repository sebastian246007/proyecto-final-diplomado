import 'package:diplomado_proyfinal/data/dto/emergency_institution_dto.dart';
import 'package:diplomado_proyfinal/data/repositories/emergency_repository.dart';
import 'package:flutter/material.dart';

class EmergencyDetailViewmodel extends ChangeNotifier {

  final EmergencyRepository repository;

  EmergencyDetailViewmodel(this.repository);

  bool isLoading = false;

  List<EmergencyInstitutionDto> institutions = [];

  Future<String?> loadInstitutions(int idEmergencia) async {

    try {

      isLoading = true;
      notifyListeners();

      institutions =
      await repository.getInstitutionsByEmergency(idEmergencia);

      return null;

    } catch (e) {

      return e.toString();

    } finally {

      isLoading = false;
      notifyListeners();

    }
  }
}