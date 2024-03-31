import 'package:algoritma_knn/features/knn/controllers/confusion_controller.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class ConfusionPage extends GetView<ConfusionController> {
  const ConfusionPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadPrediksi();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CONFUSION & PERFORMANCE',
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            Text(
              'Confusion Matrix',
              style:
                  blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 16),
            ),
            const SizedBox(
              height: 10,
            ),
            Obx(() => Center(
                  child: DataTable(
                    headingRowColor:
                        const MaterialStatePropertyAll(Colors.blue),
                    // headingTextStyle: const TextStyle(color: Colors.white),
                    dataRowColor: const MaterialStatePropertyAll(Colors.amber),
                    columns: <DataColumn>[
                      DataColumn(
                          label: Text(
                        'Aktual',
                        style: blackTextStyle.copyWith(fontWeight: bold),
                      )),
                      DataColumn(
                          label: Text('${CacheManager.loadDataClass()![0]}')),
                      DataColumn(
                          label: Text('${CacheManager.loadDataClass()![1]}')),
                    ],
                    rows: <DataRow>[
                      DataRow(
                        cells: <DataCell>[
                          DataCell(Text('${CacheManager.loadDataClass()![0]}')),
                          DataCell(Text('${controller.tp.value}')),
                          DataCell(Text('${controller.fn.value}')),
                        ],
                      ),
                      DataRow(
                        cells: <DataCell>[
                          DataCell(Text('${CacheManager.loadDataClass()![1]}')),
                          DataCell(Text('${controller.fp.value}')),
                          DataCell(Text('${controller.tn.value}')),
                        ],
                      ),
                    ],
                  ),
                )),
            const SizedBox(
              height: 40,
            ),
            Text(
              'Performance Vector',
              style:
                  blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 16),
            ),
            const SizedBox(
              height: 10,
            ),
            Obx(
              () => DataTable(
                headingRowColor: const MaterialStatePropertyAll(Colors.blue),
                // headingTextStyle: const TextStyle(color: Colors.white),
                dataRowColor: const MaterialStatePropertyAll(Colors.amber),
                columns: <DataColumn>[
                  DataColumn(
                      label: Text(
                    'Variabel',
                    style: blackTextStyle.copyWith(
                        fontWeight: semiBold, fontSize: 14),
                  )),
                  DataColumn(
                      label: Text(
                    'Hasil',
                    style: blackTextStyle.copyWith(
                        fontWeight: semiBold, fontSize: 14),
                  )),
                ],
                rows: <DataRow>[
                  DataRow(
                    cells: <DataCell>[
                      const DataCell(Text('Akurasi')),
                      DataCell(Text(
                          '${(((controller.tp.value + controller.tn.value) / (controller.tp.value + controller.tn.value + controller.fp.value + controller.fn.value)) * 100).toStringAsFixed(0)}%')),
                    ],
                  ),
                  DataRow(
                    cells: <DataCell>[
                      const DataCell(Text('Precision')),
                      DataCell(Text(
                          '${((controller.tp.value / (controller.tp.value + controller.fp.value)) * 100).toStringAsFixed(0)}%')),
                    ],
                  ),
                  DataRow(
                    cells: <DataCell>[
                      const DataCell(Text('Recall')),
                      DataCell(Text(
                          '${((controller.tp.value / (controller.tp.value + controller.fn.value)) * 100).toStringAsFixed(0)}%')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
}
