import 'package:algoritma_knn/features/knn/controllers/testing_normalisasi_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TestingNorPage extends GetView<TestingNorController> {
  const TestingNorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TESTING',
        ),
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future:
                Future.wait([controller.getDBLabel(), controller.getDBClass()]),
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
                  final columnClassList = snapshot.data![1];

                  List<PlutoColumn> columnsAll = [];
                  List<PlutoColumn> columnsLabels =
                      controller.getColumnsLabels(columnVar);

                  List<PlutoColumn> columnsClass = [
                    PlutoColumn(
                      title: 'Class',
                      field: 'class',
                      type: PlutoColumnType.select(columnClassList),
                    ),
                  ];

                  columnsAll.addAll(columnsLabels);
                  columnsAll.addAll(columnsClass);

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
                }
              } else {
                return const Center(child: Text('Unknown error'));
              }
            },
          )),
    );
  }
}
