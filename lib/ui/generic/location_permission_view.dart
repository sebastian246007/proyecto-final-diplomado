import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationPermissionView extends StatelessWidget {
  const LocationPermissionView({super.key});

  Future<void> _handleLocationPermission(BuildContext context) async {

    var status = await Permission.location.status;

    if (status.isGranted) {
      Navigator.pop(context, true);
      return;
    }

    if (status.isDenied) {
      status = await Permission.location.request();

      if (status.isGranted) {
        Navigator.pop(context, true);
        return;
      }
    }

    if (status.isPermanentlyDenied) {
      await showDialog(
        context: context,
        barrierDismissible: false,

        builder: (_) => AlertDialog(
          title: const Text("Permiso requerido"),
          content: const Text(
            "AmbuApp necesita la ubicación para funcionar. "
                "Actívala desde configuración.",
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await openAppSettings();
              },
              child: const Text("Abrir configuración"),
            ),
          ],
        ),
      );
    }

    Navigator.pop(context, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.location_on_outlined,
                size: 80,
                color: Colors.redAccent,
              ),

              const SizedBox(height: 20),

              const Text(
                "Permitir acceso a la ubicación",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Para encontrar ambulancias cercanas necesitamos acceder a tu ubicación actual.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton.icon(
                  onPressed: () => _handleLocationPermission(context),
                  icon: const Icon(Icons.my_location),
                  label: const Text("Permitir ubicación"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
