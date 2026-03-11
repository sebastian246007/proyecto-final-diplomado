import 'package:diplomado_proyfinal/data/repositories/emergency_repository.dart';
import 'package:diplomado_proyfinal/ui/emergency_detail/emergency_detail_view.dart';
import 'package:diplomado_proyfinal/ui/emergency_detail/emergency_detail_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'history_viewmodel.dart';

class HistoryView extends StatefulWidget {

  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<HistoryViewModel>().loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {

    final vm = context.watch<HistoryViewModel>();

    return Scaffold(

      appBar: AppBar(
        title: const Text("Mis solicitudes"),
      ),

      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())

          : ListView.builder(

        itemCount: vm.history.length,

        itemBuilder: (context, index) {

          final item = vm.history[index];

          String statusText;
          IconData statusIcon;

          if (item.cantidadFinalizados > 0) {

            statusText = "Solicitud finalizada";
            statusIcon = Icons.check_circle;

          } else if (item.cantidadAceptados > 0) {

            statusText =
            "Aceptado por ${item.cantidadAceptados} servicio(s) de salud";
            statusIcon = Icons.phone_android;

          } else {

            statusText = "Buscando servicio de salud...";
            statusIcon = Icons.access_time;

          }
          return GestureDetector(

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChangeNotifierProvider(
                    create: (_) => EmergencyDetailViewmodel(
                      EmergencyRepository(),
                    ),
                    child: EmergencyDetailView(
                      idEmergencia: item.idEmergencia,
                    ),
                  ),
                ),
              );

            },

            child: Container(

                margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8),

                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                    )
                  ],
                ),

                child: Row(
                  children: [

                    Icon(
                      statusIcon,
                      color: Colors.red,
                      size: 36,
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            item.nroSolicitud,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(item.fecha),

                          const SizedBox(height: 6),

                          Text(
                            statusText,
                            style: const TextStyle(
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                )
            ),
          );
        },
      ),
    );
  }
}