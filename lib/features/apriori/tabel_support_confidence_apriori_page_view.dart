import 'package:algoritma_knn/features/apriori/controllers/tabel_support_confidence_apriori_controller.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TabelSupportConfidenceAprioriPage
    extends GetView<TabelSupportConfidenceAprioriController> {
  final searchController = TextEditingController(text: '');

  TabelSupportConfidenceAprioriPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SUPPORT & CONFIDENCE',
        ),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: controller.getRowsFromData(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                if (snapshot.data == null || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Tidak ada data'));
                } else {
                  return PlutoGrid(
                    columns:
                        controller.getColumnsLabels(controller.getDBLabel()),
                    rows: snapshot.data!,
                    onChanged: (PlutoGridOnChangedEvent event) {
                      print(event.value);
                    },
                    onSelected: (event) {
                      print(event);
                    },
                    onLoaded: (event) {},
                  );
                }
              } else {
                return const Center(child: Text('Unknown error'));
              }
            },
          ),
        ),
      ),
    );
  }
}
