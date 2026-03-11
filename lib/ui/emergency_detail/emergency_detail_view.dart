import 'package:diplomado_proyfinal/data/dto/emergency_institution_dto.dart';
import 'package:diplomado_proyfinal/ui/emergency_detail/emergency_detail_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EmergencyDetailView extends StatefulWidget {
  final int idEmergencia;

  const EmergencyDetailView({super.key, required this.idEmergencia});

  @override
  State<EmergencyDetailView> createState() => _EmergencyDetailViewState();
}

class _EmergencyDetailViewState extends State<EmergencyDetailView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<EmergencyDetailViewmodel>().loadInstitutions(
        widget.idEmergencia,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<EmergencyDetailViewmodel>();

    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Seguimiento", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Revise el estatus en tiempo real de los servicios de sus notificaciones.",
              style: TextStyle(fontSize: 13),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: viewModel.isLoading
                ? const Center(child: CircularProgressIndicator())
                : viewModel.institutions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.local_shipping_outlined,
                          size: 60,
                          color: Colors.red,
                        ),

                        SizedBox(height: 15),

                        Text(
                          "Buscando ambulancias...",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: viewModel.institutions.length,
                    itemBuilder: (context, index) {
                      final item = viewModel.institutions[index];

                      return EmergencyCard(institution: item);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class EmergencyCard extends StatelessWidget {
  final EmergencyInstitutionDto institution;

  const EmergencyCard({super.key, required this.institution});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),

      child: Row(
        children: [
          const Icon(Icons.local_hospital, color: Colors.red, size: 40),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  institution.institucionNombre,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                Text(
                  institution.institucionDireccion,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                Text(
                  institution.institucionTipo,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                const SizedBox(height: 4),

                Text(
                  "Solicitado ${institution.fecha}",
                  style: const TextStyle(color: Colors.blue, fontSize: 12),
                ),
              ],
            ),
          ),

          Text(
            institution.institucionTipo,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
