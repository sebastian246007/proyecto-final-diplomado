import 'package:flutter/material.dart';
import '../../data/dto/emergency_history_dto.dart';
import '../../data/repositories/emergency_history_repository.dart';

class HistoryViewModel extends ChangeNotifier {

  final EmergencyHistoryRepository repository;

  HistoryViewModel(this.repository);

  bool isLoading = false;
  String? errorMessage;

  List<EmergencyHistoryDto> history = [];

  Future<void> loadHistory() async {

    try {

      isLoading = true;
      notifyListeners();

      history = await repository.getHistory();

    } catch (e) {

      errorMessage = e.toString();

    } finally {

      isLoading = false;
      notifyListeners();

    }
  }
}