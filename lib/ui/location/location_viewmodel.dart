import 'package:diplomado_proyfinal/data/repositories/location_repository.dart';
import 'package:diplomado_proyfinal/data/requests/emergency_request.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';


class LocationViewModel extends ChangeNotifier {

  final LocationRepository repository;

  LocationViewModel(this.repository);

  LatLng? currentPosition;

  String address = "";

  bool isLoading = false;

  Future<void> initLocation() async {

    isLoading = true;
    notifyListeners();

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    currentPosition = LatLng(
      position.latitude,
      position.longitude,
    );

    await getAddressFromLatLng();

    isLoading = false;
    notifyListeners();
  }

  Future<void> updatePosition(LatLng newPosition) async {

    currentPosition = newPosition;

    await getAddressFromLatLng();

    notifyListeners();
  }

  Future<void> getAddressFromLatLng() async {

    if (currentPosition == null) return;

    try {

      List<Placemark> placemarks = await placemarkFromCoordinates(
        currentPosition!.latitude,
        currentPosition!.longitude,
      );

      final place = placemarks.first;

      address =
      "${place.street}, ${place.locality}";

    } catch (e) {
      address = "";
    }
  }

  Future<String?> requestMedicalAttentionOtherPerson(
      EmergencyRequest request) async {

    try {

      isLoading = true;
      notifyListeners();

      final response = await repository.requestMedicalAttentionOtherPerson(
        request,
      );

      return response;

    } catch (e) {
      return e.toString();
    } finally {

      isLoading = false;
      notifyListeners();
    }
  }
}