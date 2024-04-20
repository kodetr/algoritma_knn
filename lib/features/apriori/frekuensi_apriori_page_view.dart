import 'package:algoritma_knn/features/apriori/controllers/frekuensi_apriori_controller.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class FrekuensiAprioriPage extends GetView<FrekuensiAprioriController> {
  const FrekuensiAprioriPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadTabular();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FREKUENSI',
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Obx(
                () {
                  List<DataRow> rows =
                      controller.mapApriori.entries.map((entry) {
                    return DataRow(cells: [
                      DataCell(Text(entry.key)),
                      DataCell(Text(entry.value.toString())),
                    ]);
                  }).toList();

                  return DataTable(
                    horizontalMargin: 80,
                    columnSpacing: 100,
                    headingRowHeight: 50,
                    dividerThickness: 0,
                    // dataRowColor: const MaterialStatePropertyAll(Colors.yellow),
                    headingRowColor:
                        const MaterialStatePropertyAll(Color(0xff1e224f)),
                    // hColor.fromARGB(255, 21, 42, 76)(color: Colors.white),
                    // dataRowColor: const MaterialStatePropertyAll(Colors.amber),
                    columns: <DataColumn>[
                      DataColumn(
                        label: Text(
                          'ITEM',
                          style: whiteTextStyle.copyWith(
                              fontWeight: bold, color: Colors.white),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'FREKUENSI',
                          style: blackTextStyle.copyWith(
                            fontWeight: bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                    rows: rows,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
