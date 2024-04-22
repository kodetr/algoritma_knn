import 'package:algoritma_knn/features/knn/controllers/item_prediksi_k_controller.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class ItemPrediksiKPage extends GetView<ItemPrediksiKController> {
  final searchController = TextEditingController(text: '');

  // NotepadModel? selectedNotepads;

  ItemPrediksiKPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
          children: [
            const SizedBox(
              height: 30,
            ),
            SizedBox(
              height: 220,
              child: FutureBuilder(
                future: Future.wait([controller.getDBLabel()]),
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
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomFillButton(
              title: 'SIMPAN',
              color: purpleColor,
              onPressed: () {
                List<Map<String, dynamic>> modifiedData =
                    controller.stateManager!.rows.map((PlutoRow row) {
                  return row.cells.map((key, value) {
                    return MapEntry(key, value.value); // Dapatkan nilai sel
                  });
                }).toList();
                if (modifiedData.isNotEmpty) {
                  CacheManager.saveTestingItem(modifiedData);

                  CustomSnackBar.showToast(
                      context, "Data Testing berhasil disimpan");
                } else {
                  CustomSnackBar.showToast(
                      context, "Data Testing masih kosong");
                }
              },
            ),
            const SizedBox(
              height: 20,
            ),
            CustomFormField(
              title: 'Nilai K',
              filled: false,
              inputType: TextInputType.number,
              controller: controller.jumlahKContoller,
              onValidator: (value) {
                List<int> numbers = List.generate(20, (index) => index + 1);
                if (value == null || value.isEmpty || numbers.contains(value)) {
                  return 'Silakan masukkan angka antara 1 dan 20';
                }

                return null;
              },
            ),
            const SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  text:
                      'Menentukan nilai k dengan mengambil nilai terkecil dari distance sesuai K, K adalah jumlah tetangga terdekat yang akan dipertimbangkan untuk menentukan klasifikasi. Pemilihan nilai K yang tepat sangat krusial karena dapat mempengaruhi performa dari algoritma KNN',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'DISTANCE',
              color: purpleColor,
              onPressed: () {
                String jumlahData = controller.loadJumlahTesting();

                if (controller.jumlahKContoller.text.isNotEmpty) {
                  if (int.parse(jumlahData) == 1) {
                    CacheManager.saveKNNJUMLAHK(
                        controller.jumlahKContoller.text);

                    controller.saveDistanceItem(context);
                  } else {
                    CustomSnackBar.showToast(
                        context, "Data testing tidak boleh lebih dari 1");
                  }
                } else {
                  CustomSnackBar.showToast(
                      context, "Inputan nilai K belum diisi!");
                }
              },
            ),
            const SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}
