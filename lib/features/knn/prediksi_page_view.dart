import 'package:algoritma_knn/features/knn/controllers/prediksi_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class PrediksiPage extends GetView<PrediksiController> {
  const PrediksiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PREDIKSI',
        ),
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: Future.wait([controller.getDBPrediksi()]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                if (snapshot.data == null || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Tidak ada data'));
                } else {
                  final columnVar = snapshot.data![0];

                  columnVar.sort((a, b) {
                    if (a == "uji") {
                      return -1;
                    } else if (b == "uji") {
                      return 1;
                    }
                    if (a == "Kelas Actual") {
                      return -1;
                    } else if (b == "Kelas Actual") {
                      return 1;
                    }
                    if (a == "Kelas Prediksi") {
                      return -1;
                    } else if (b == "Kelas Prediksi") {
                      return 1;
                    }
                    return 0;
                  });

                  List<PlutoColumn> columnsAll = [];

                  List<PlutoColumn> columnsLabels =
                      controller.getColumnsLabels(columnVar);

                  columnsAll.addAll(columnsLabels);

                  return PlutoGrid(
                      columns: columnsAll,
                      rows: controller.rows,
                      // rowColorCallback: (rowColorContext) {
                      // print(rowColorContext.row.cells['uji1']);
                      // if (rowColorContext.rowIdx < 1) {
                      //   return Colors.green.withOpacity(0.3);
                      // }
                      //   return Colors.white;
                      // },
                      onChanged: (PlutoGridOnChangedEvent event) {
                        print(event.value);
                      },
                      onSelected: (event) {
                        print(event);
                      },
                      onLoaded: (event) {
                        controller.stateManager = event.stateManager;

                        final List<PlutoRow> newRows =
                            controller.getRowsFromData();

                        event.stateManager.appendRows(newRows);

                        // configuration:
                        // PlutoGridConfiguration(
                        //   style: PlutoGridStyleConfig(
                        //     enableGridBorderShadow: true,
                        //     checkedColor: greyColor,
                        //     activatedColor: redColor,
                        //     activatedBorderColor: greyColor,
                        //   ),
                        // );
                      });
                }
              } else {
                return const Center(child: Text('Unknown error'));
              }
            },
          )),
    );
  }
}
