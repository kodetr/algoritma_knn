import 'dart:convert';

import 'package:algoritma_knn/features/naive_bayes/controllers/training_naive_bayes_controller.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/excel_to_json.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TrainingNaiveBayesPage extends GetView<TrainingNaiveBayesController> {
  const TrainingNaiveBayesPage({super.key});
  // final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TRAINING',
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
          PopupMenuButton(
            color: Colors.white,
            position: PopupMenuPosition.under,
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) {
              List<PopupMenuEntry> list = [];
              list.add(
                const PopupMenuItem(
                  value: 1,
                  child: Text('Save'),
                ),
              );
              list.add(
                const PopupMenuItem(
                  value: 2,
                  child: Text('Excel'),
                ),
              );
              list.add(
                const PopupMenuItem(
                  value: 3,
                  child: Text('Delete'),
                ),
              );

              return list;
            },
            onSelected: (value) async {
              if (value == 1) {
                List<Map<String, dynamic>> modifiedData =
                    controller.stateManager!.rows.map((PlutoRow row) {
                  return row.cells.map((key, value) {
                    return MapEntry(key, value.value); // Dapatkan nilai sel
                  });
                }).toList();
                // print(modifiedData);

                controller.saveDataTraining(context, modifiedData);

                //! for (var element in modifiedData) {
                //!   // print(element['X']); // mengambil data X
                //!   // print(element.keys.elementAt(0)); // mengambil kolom

                //!   element.forEach((key, value) {
                //!     print(key);
                //!   });
                //! }
              } else if (value == 2) {
                var excel = await ExcelToJson().convert();
                var data = jsonDecode(excel!);
                List list = data['Sheet1'];
                List<Map<String, dynamic>> listData = [];
                for (var element in list) {
                  listData.add(element);
                }

                controller.saveDataTraining(context, listData);
              } else if (value == 3) {
                controller.stateManager!.removeCurrentRow();
              }
            },
          ),
        ],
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
                    // PlutoColumn(
                    //   title: 'CLASS VALUE',
                    //   field: 'class_value',
                    //   type: PlutoColumnType.number(),
                    // ),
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
