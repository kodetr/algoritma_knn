import 'dart:ffi';

import 'package:algoritma_knn/features/prosessing/controllers/prediksi_output_controller.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pluto_grid/pluto_grid.dart';

class PrediksiOutputPage extends GetView<PrediksiOutputController> {
  const PrediksiOutputPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PREDIKSI',
        ),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  if (CacheManager.loadDataKomposisi() != 'Tidak Ada') {
                    return const PrediksiKomposisiDialog();
                  } else {
                    return const PrediksiDialog();
                  }
                },
              );
            },
            color: whiteColor,
            icon: const Icon(Icons.help),
            iconSize: 25,
          ),
        ],
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future: Future.wait([
              controller.getDBLabel(),
            ]),
            // Future.wait([controller.getDBLabel(), controller.getDBClass()]),
            builder: (context, snapshot) {
              if (snapshot.data != null) {
                final columnVar = snapshot.data![0];
                // final columnClassList = snapshot.data![1];

                List<PlutoColumn> columnsAll = [];
                List<PlutoColumn> columnsLabelVar =
                    controller.getColumnsLabel(columnVar);

                List<PlutoColumn> columnsClass = [
                  PlutoColumn(
                    enableEditingMode: false,
                    title: 'DISTANCE',
                    field: 'distance',
                    type: PlutoColumnType.text(),
                  ),
                  PlutoColumn(
                    enableEditingMode: false,
                    title: 'CLASS',
                    field: 'class',
                    type: PlutoColumnType.text(),
                  ),
                ];

                columnsAll.addAll(columnsLabelVar);
                columnsAll.addAll(columnsClass);

                return PlutoGrid(
                  columns: columnsAll,
                  rows: controller.rows,
                  rowColorCallback: (rowColorContext) {
                    if (rowColorContext.rowIdx <
                        int.parse(CacheManager.loadDataKNNJUMLAHK()!)) {
                      return Colors.green.withOpacity(0.3);
                    }
                    return Colors.white;
                  },
                  // onChanged: (PlutoGridOnChangedEvent event) {
                  //   print(event.value);
                  // },
                  // onSelected: (event) {
                  //   print(event);
                  // },
                  onLoaded: (event) {
                    controller.stateManager = event.stateManager;

                    final List<PlutoRow> newRows = controller.getRowsFromData();

                    event.stateManager.appendRows(newRows);
                  },
                  configuration: const PlutoGridConfiguration(
                      enableMoveDownAfterSelecting: false,
                      enableMoveHorizontalInEditing: false,
                      style: PlutoGridStyleConfig(
                        // cellColorInReadOnlyState: Colors.black,
                        // cellColorInEditState: Colors.black,
                        // cellColorGroupedRow: Colors.black,
                        // activatedBorderColor: Colors.black,
                        // activatedColor: Colors.black,
                        // checkedColor: Colors.black,
                        borderColor: Color.fromARGB(255, 169, 169, 169),
                      )),
                );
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

class PrediksiDialog extends GetView<PrediksiOutputController> {
  const PrediksiDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.resultLoadPrediksi();
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        // margin: const EdgeInsets.only(top: 50),
        height: 300,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: lightBackgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Result',
              style: blackTextStyle.copyWith(
                fontSize: 20,
                fontWeight: semiBold,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.resultListPrediksi.length,
                  itemBuilder: (context, index) {
                    return Center(
                      child: Text('${controller.resultListPrediksi[index]}',
                          style: blackTextStyle.copyWith(
                              fontSize: 13, fontWeight: medium)),
                    );
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                Text('Jadi data Testing dengan nilai',
                    style: blackTextStyle.copyWith(
                        fontSize: 15, fontWeight: medium)),
                FutureBuilder(
                  future: controller.readDataTesting(),
                  builder: (context, snapshot) {
                    return Text(
                        snapshot.data != null
                            ? snapshot.data!.elementAt(0).toString().substring(
                                1,
                                snapshot.data!.elementAt(0).toString().length -
                                    1)
                            : '',
                        style: blackTextStyle.copyWith(
                            fontSize: 12, fontWeight: bold));
                  },
                ),
                Text('Adalah Kelas "${controller.resultPrediksi()}"',
                    style: blackTextStyle.copyWith(
                        fontSize: 15, fontWeight: medium)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class PrediksiKomposisiDialog extends StatelessWidget {
  const PrediksiKomposisiDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        // margin: const EdgeInsets.only(top: 50),
        height: 600,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: lightBackgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hasil Prediksi',
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: semiBold,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            const SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [],
              ),
            )
          ],
        ),
      ),
    );
  }
}
