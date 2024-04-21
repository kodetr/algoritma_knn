import 'package:algoritma_knn/features/apriori/controllers/tabel_rules_apriori_controller.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TabelRulesAprioriPage extends GetView<TabelRulesAprioriController> {
  final searchController = TextEditingController(text: '');

  TabelRulesAprioriPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'RULES',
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
                    rowColorCallback: (rowColorContext) {
                      var confStr = rowColorContext.row.cells['Conf']?.value;
                      if (confStr != null) {
                        double conf = double.tryParse(confStr) ?? 0.0;
                        double bestConf = double.tryParse(
                                CacheManager.loadDataConfidenctTerbaik()
                                    .toString()) ??
                            0.0;
                        double tolerance =
                            0.05; // Toleransi yang Anda tentukan, misal 5%

                        if ((conf - tolerance <= bestConf) &&
                            (conf + tolerance >= bestConf)) {
                          return Colors.red.withOpacity(0.2);
                        }
                      }

                      // if (double.parse(conf) ==
                      //     double.parse(CacheManager.loadDataConfidenctTerbaik()
                      //         .toString())) {
                      //   return Colors.red.withOpacity(0.2);
                      // }
                      return Colors.transparent;
                    },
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
