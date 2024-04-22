import 'package:algoritma_knn/features/knn/controllers/euclidean_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class EuclideanPage extends GetView<EuclideanController> {
  const EuclideanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EUCLIDEAN',
        ),
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: Future.wait([controller.getDBEuclidean()]),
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

                  List<PlutoColumn> columnsAll = [];
                  List<PlutoColumn> columnsLabels =
                      controller.getColumnsLabels(columnVar);

                  columnsAll.addAll(columnsLabels);

                  return PlutoGrid(
                      columns: columnsAll,
                      rows: controller.rows,
                      // rowColorCallback: (rowColorContext) {
                      //   print(rowColorContext.row.cells['uji1']);
                      //   // if (rowColorContext.rowIdx <
                      //   //     int.parse(CacheManager().loadDat()!)) {
                      //   //   return Colors.green.withOpacity(0.3);
                      //   // }
                      //   return Colors.white;
                      // },
                      onChanged: (PlutoGridOnChangedEvent event) {
                        print(event.value);
                      },
                      onSelected: (event) {
                        print(event);
                      },
                      onLoaded: (event) {
                        // for (var row in controller.rows) {
                        //   if (row.cells['uji1']!.value == smallestValue) {
                        //     print('putih');
                        //     // controller.rows.setColor(Colors
                        //     //     .yellow); // Menggunakan method setColor untuk memberikan warna pada baris
                        //   }
                        // }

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
