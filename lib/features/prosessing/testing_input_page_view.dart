import 'package:algoritma_knn/features/prosessing/controllers/testing_input_controller.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TestingInputPage extends GetView<TestingInputController> {
  const TestingInputPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TESTING',
        ),
        actions: [
          IconButton(
            onPressed: () {
              controller.stateManager!.appendNewRows(count: 1);
            },
            color: whiteColor,
            icon: const Icon(Icons.add),
            iconSize: 25,
          ),
          IconButton(
            onPressed: () {
              controller.stateManager!.removeCurrentRow();
            },
            color: whiteColor,
            icon: const Icon(Icons.delete),
            iconSize: 25,
          ),
          IconButton(
            onPressed: () {
              List<Map<String, dynamic>> modifiedData =
                  controller.stateManager!.rows.map((PlutoRow row) {
                return row.cells.map((key, value) {
                  return MapEntry(key, value.value); // Dapatkan nilai sel
                });
              }).toList();
              // print(modifiedData);
              controller.saveDataTesting(context, modifiedData);

              //! for (var element in modifiedData) {
              //!   // print(element['X']); // mengambil data X
              //!   // print(element.keys.elementAt(0)); // mengambil kolom

              //!   element.forEach((key, value) {
              //!     print(key);
              //!   });
              //! }
            },
            color: whiteColor,
            icon: const Icon(Icons.save),
            iconSize: 25,
          ),
        ],
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: Future.wait([controller.getDBLabel()]),
            // Future.wait([controller.getDBLabel(), controller.getDBClass()]),
            builder: (context, snapshot) {
              if (snapshot.data != null) {
                final columnVar = snapshot.data![0];
                // final columnClassList = snapshot.data![1];

                List<PlutoColumn> columnsAll = [];
                List<PlutoColumn> columnsLabels =
                    controller.getColumnsLabels(columnVar);

                // List<PlutoColumn> columnsClass = [
                //   PlutoColumn(
                //     title: 'CLASS',
                //     field: 'class',
                //     type: PlutoColumnType.select(columnClassList),
                //   ),
                // ];

                columnsAll.addAll(columnsLabels);
                // columnsAll.addAll(columnsClass);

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
