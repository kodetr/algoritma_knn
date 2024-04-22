import 'dart:convert';
import 'package:algoritma_knn/features/kmeans/controllers/tabel_kmeans_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TabelKmeansPage extends GetView<TabelKmeansController> {
  const TabelKmeansPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadTabelKmeans();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CLUSTER',
        ),
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: Future.wait([controller.getDBKMEANS()]),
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
                  // print(controller.loadJumlahTesting());
                  List<PlutoColumn> columnsId = [
                    PlutoColumn(
                      title: 'id',
                      field: 'id',
                      type: PlutoColumnType.text(),
                    ),
                  ];
                  List<PlutoColumn> columnsCluster = [
                    PlutoColumn(
                      title: 'cluster',
                      field: 'cluster',
                      type: PlutoColumnType.text(),
                    ),
                  ];

                  columnsAll.addAll(columnsId);
                  columnsAll.addAll(columnsCluster);
                  columnsAll.addAll(columnsLabels);

                  //! batas set row
                  //! -----------------------------------------------
                  List<String> columRow = [];
                  columRow.add('id');
                  columRow.add('cluster');
                  columRow.addAll(columnVar);

                  final dataRow = jsonDecode(controller.jsonTabel.value);
                  List<List<dynamic>> convertedData = [];

                  if (dataRow is List<dynamic>) {
                    convertedData = dataRow.cast<List<dynamic>>();
                  }

                  // print(convertedData);

                  // Konversi data ke dalam format yang sesuai dengan PlutoGrid
                  List<PlutoRow> rows = convertedData.map((rowData) {
                    Map<String, PlutoCell> cellsMap = {};
                    for (int i = 0; i < rowData.length; i++) {
                      String dataKey = columRow[i];
                      cellsMap[dataKey] = PlutoCell(value: rowData[i]);
                    }
                    return PlutoRow(cells: cellsMap);
                  }).toList();

                  return PlutoGrid(
                      columns: columnsAll,
                      rows: rows,
                      onChanged: (PlutoGridOnChangedEvent event) {
                        print(event.value);
                      },
                      onSelected: (event) {
                        print(event);
                      },
                      onLoaded: (event) {
                        controller.stateManager = event.stateManager;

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
