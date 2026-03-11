import 'package:diplomado_proyfinal/data/repositories/emergency_history_repository.dart';
import 'package:diplomado_proyfinal/data/repositories/emergency_repository.dart';
import 'package:diplomado_proyfinal/data/repositories/location_repository.dart';
import 'package:diplomado_proyfinal/data/requests/emergency_request.dart';
import 'package:diplomado_proyfinal/data/util/session_manager.dart';
import 'package:diplomado_proyfinal/service/local_notification_service.dart';
import 'package:diplomado_proyfinal/ui/emergency_detail/emergency_detail_view.dart';
import 'package:diplomado_proyfinal/ui/emergency_detail/emergency_detail_viewmodel.dart';
import 'package:diplomado_proyfinal/ui/generic/location_permission_view.dart';
import 'package:diplomado_proyfinal/ui/generic/server_error_view.dart';
import 'package:diplomado_proyfinal/ui/history/history_view.dart';
import 'package:diplomado_proyfinal/ui/history/history_viewmodel.dart';
import 'package:diplomado_proyfinal/ui/home/home_viewmodel.dart';
import 'package:diplomado_proyfinal/ui/location/location_view.dart';
import 'package:diplomado_proyfinal/ui/location/location_viewmodel.dart';
import 'package:diplomado_proyfinal/ui/login/login_view.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<HomeViewmodel>().loadEmergencyInCourse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewmodel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "AmbuApp",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.red,
            child: Icon(Icons.add, color: Colors.white),
          ),
        ),
        actions:  [
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: "Cerrar sesión",
            onPressed: () async {

              await SessionManager.clearSession();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginView(),
                ),
                    (route) => false,
              );
            },
          ),
        ],
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "¿Tienes una emergencia?",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "Presiona este botón",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 40),

          Center(
            child: GestureDetector(
              onTap: viewModel.isLoading
                  ? null
                  : () async {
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
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text("Cancelar"),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text("Aceptar"),
                            ),
                          ],
                        ),
                      );

                      if (confirm != true) return;

                      Position position = await Geolocator.getCurrentPosition(
                        desiredAccuracy: LocationAccuracy.high,
                      );

                      final userData = await SessionManager.getUser();

                      final request = EmergencyRequest(
                        imageAccidente: null,
                        latitud: position.latitude.toString(),
                        longitud: position.longitude.toString(),
                        mensaje: "Emergencia",
                        direccion: "Direccion de prueba",
                        idPersonaAccidente: userData!.idPersona,
                        idPersonaSolicitud: userData!.idPersona,
                      );

                      final result = await viewModel.requestMedicalAttention(
                        request,
                      );

                      if (!context.mounted) return;

                      if (result != null) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(result)));

                        if (viewModel.errorMessage!.contains(
                          "ClientException:",
                        )) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ServerErrorView(
                                message:
                                    "Error de servidor, intenta de nuevo por favor",
                              ),
                            ),
                          );
                        } else if (viewModel.errorMessage!.contains(
                          "Exception:",
                        )) {
                          final String cleanMessage = viewModel.errorMessage!
                              .replaceFirst(
                                "Exception: Error de servidor Exception:",
                                "Error",
                              );

                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(cleanMessage)));
                        } else {
                          LocalNotificationService().showNotification(
                            id: 1,
                            title: "Solicitud realizada con éxito.",
                            body: result,
                          );

                          viewModel.loadEmergencyInCourse();
                        }
                      }
                    },

              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red.withOpacity(0.2),
                    ),
                  ),

                  Container(
                    width: 140,
                    height: 140,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: Center(
                      child: viewModel.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 60,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 60),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                /// Solicitudes
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangeNotifierProvider(
                            create: (_) =>
                                HistoryViewModel(EmergencyHistoryRepository()),
                            child: const HistoryView(),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 130,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 6),
                        ],
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.history, color: Colors.red),
                            SizedBox(height: 10),
                            Text(
                              "Mis solicitudes",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Historial de solicitudes",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // solicitud 3era persona
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangeNotifierProvider(
                            create: (_) =>
                                LocationViewModel(LocationRepository()),
                            child: const LocationView(),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 130,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 6),
                        ],
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.volunteer_activism, color: Colors.red),
                            SizedBox(height: 10),
                            Text(
                              "¿Quieres ayudar?",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Ayuda a otras personas",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          if (viewModel.emergencyInCourseCount > 0)
            GestureDetector(
              onTap: () {

                if (viewModel.emergencyInCourseCount > 1) {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                        create: (_) =>
                            HistoryViewModel(EmergencyHistoryRepository()),
                        child: const HistoryView(),
                      ),
                    ),
                  );

                }
                else {

                  final emergencia = viewModel.emergenciesInCourse.first;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider(
                        create: (_) => EmergencyDetailViewmodel(
                          EmergencyRepository(),
                        ),
                        child: EmergencyDetailView(
                          idEmergencia: emergencia['id'],
                        ),
                      ),
                    ),
                  );
                }
              },

              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "${viewModel.emergencyInCourseCount} solicitud(es) en curso",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
