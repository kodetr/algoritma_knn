import 'package:algoritma_knn/features/kmeans/controllers/euclidean_kmeans_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class EuclideanKmeansPage extends GetView<EuclideanKmeansController> {
  const EuclideanKmeansPage({super.key});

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
              if (snapshot.data != null) {
                final columnVar = snapshot.data![0];

                List<PlutoColumn> columnsAll = [];
                List<PlutoColumn> columnsLabels =
                    controller.getColumnsLabels(columnVar);

                columnsAll.addAll(columnsLabels);

                return PlutoGrid(
                    columns: columnsAll,
                    rows: controller.rows,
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
              } else if (snapshot.hasError) {
                return Text("Error: ${snapshot.error}");
              } else {
                return const CircularProgressIndicator();
              }
            },
          )),
    );
  }
}
