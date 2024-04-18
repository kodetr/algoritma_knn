import 'package:algoritma_knn/features/apriori/controllers/tabel_scaning_apriori_controller%20copy.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TabelScaningAprioriPage extends GetView<TabelScaningAprioriController> {
  final searchController = TextEditingController(text: '');

  TabelScaningAprioriPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    controller.loadData();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SCANING DATASET',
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
                return Text('Error: ${snapshot.error}');
              } else if (snapshot.hasData) {
                if (snapshot.data == null || snapshot.data!.isEmpty) {
                  return const Text('Tidak ada data');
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
                    onLoaded: (event) {
                      // controller.stateManager = event.stateManager;

                      // final List<PlutoRow> newRows = controller.getRowsFromData();
                      // event.stateManager.appendRows(newRows);

                      // configuration:
                      // PlutoGridConfiguration(
                      //   style: PlutoGridStyleConfig(
                      //     enableGridBorderShadow: true,
                      //     checkedColor: greyColor,
                      //     activatedColor: redColor,
                      //     activatedBorderColor: greyColor,
                      //   ),
                      // );
                    },
                  );
                }
              } else {
                return const Text('Unknown error');
              }

              // List<PlutoRow> rows = snapshot.data!;

              // return PlutoGrid(
              //   columns: controller.getColumnsLabels(controller.getDBLabel()),
              //   rows: rows,
              //   onChanged: (PlutoGridOnChangedEvent event) {
              //     print(event.value);
              //   },
              //   onSelected: (event) {
              //     print(event);
              //   },
              //   onLoaded: (event) {
              //     // controller.stateManager = event.stateManager;

              //     // final List<PlutoRow> newRows = controller.getRowsFromData();
              //     // event.stateManager.appendRows(newRows);

              //     // configuration:
              //     // PlutoGridConfiguration(
              //     //   style: PlutoGridStyleConfig(
              //     //     enableGridBorderShadow: true,
              //     //     checkedColor: greyColor,
              //     //     activatedColor: redColor,
              //     //     activatedBorderColor: greyColor,
              //     //   ),
              //     // );
              //   },
              // );
            },
          ),
        ),
      ),
    );
  }
}
