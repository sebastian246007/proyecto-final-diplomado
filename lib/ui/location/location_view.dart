import 'package:diplomado_proyfinal/data/requests/emergency_request.dart';
import 'package:diplomado_proyfinal/service/local_notification_service.dart';
import 'package:diplomado_proyfinal/ui/generic/location_permission_view.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import 'location_viewmodel.dart';

class LocationView extends StatefulWidget {
  const LocationView({super.key});

  @override
  State<LocationView> createState() => _LocationViewState();
}

class _LocationViewState extends State<LocationView> {

  GoogleMapController? mapController;
  late TextEditingController addressController;

  @override
  void initState() {
    super.initState();
    addressController = TextEditingController();
    Future.microtask(() {
      context.read<LocationViewModel>().initLocation();
    });
  }

  @override
  Widget build(BuildContext context) {

    final vm = context.watch<LocationViewModel>();
    addressController.text = vm.address;
    if (vm.isLoading && vm.currentPosition == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(

      body: Stack(

        children: [

          GoogleMap(

            initialCameraPosition: CameraPosition(
              target: vm.currentPosition!,
              zoom: 16,
            ),

            onMapCreated: (controller) {
              mapController = controller;
            },

            onCameraMove: (cameraPosition) {
              vm.currentPosition = cameraPosition.target;
            },

            onCameraIdle: () async {
              await vm.getAddressFromLatLng();
              vm.notifyListeners();
            },

            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: true,
          ),

          const Center(
            child: Icon(
              Icons.location_pin,
              size: 50,
              color: Colors.red,
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,

            child: Container(

              padding: const EdgeInsets.all(16),

              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text(
                    "Ubica el punto de la emergencia",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: addressController,

                    decoration: InputDecoration(
                      hintText: "Buscando dirección...",

                      filled: true,
                      fillColor: Colors.red.shade100,

                      suffixIcon: const Icon(Icons.search),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.all(16),
                      ),

                      onPressed: vm.isLoading ? null : () async {

                        final lat = vm.currentPosition!.latitude;
                        final lng = vm.currentPosition!.longitude;

                        var status = await Permission.location.status;

                        if (!status.isGranted) {

                          final hasPermission = await Navigator.push<bool>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LocationPermissionView(),
                            ),
                          );

                          if (hasPermission != true) return;
                        }

                        bool? confirm = await showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Confirmar solicitud"),
                            content: const Text(
                              "¿Deseas enviar una solicitud de emergencia?",
                            ),
                            actions: [

                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(context, false),
                                child: const Text("Cancelar"),
                              ),

                              ElevatedButton(
                                onPressed: () =>
                                    Navigator.pop(context, true),
                                child: const Text("Aceptar"),
                              ),
                            ],
                          ),
                        );

                        if (confirm != true) return;

                        final request = EmergencyRequest(
                          imageAccidente: null,
                          latitud: lat.toString(),
                          longitud: lng.toString(),
                          mensaje: "Emergencia",
                          direccion: vm.address,
                          idPersonaAccidente: 1,
                          idPersonaSolicitud: 4,
                        );

                        final result = await vm
                            .requestMedicalAttentionOtherPerson(request);

                        if (!context.mounted) return;

                        if (result != null) {

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(result)),
                          );

                          LocalNotificationService().showNotification(
                            id: 1,
                            title: result.contains("Error")
                                ? "Error en la solicitud"
                                : "Solicitud realizada con éxito",
                            body: result,
                          );
                        }
                      },

                      child: const Text(
                        "Enviar solicitud",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}