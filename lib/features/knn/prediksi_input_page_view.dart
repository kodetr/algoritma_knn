import 'package:algoritma_knn/features/knn/controllers/prediksi_input_controller.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class PrediksiInputPage extends GetView<PrediksiInputController> {
  PrediksiInputPage({super.key});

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
            onPressed: () async {
              List<Map<String, dynamic>> cekTrening =
                  await controller.readDataTesting();

              if (controller.komposisi.value == 'Tidak Ada') {
                if (cekTrening.length == 1) {
                  await controller.saveDistance(context);
                } else {
                  CustomSnackBar.showToast(context,
                      "Tidak bisa di prediksi karena data Testing lebih dari satu");
                }
              } else {
                CustomSnackBar.showToast(context, "Masih dalam pengembangan");
              }

              CacheManager.saveKNNJUMLAHK(controller.jumlahKContoller.text);
              CacheManager.saveKomposisi(controller.komposisi.value);
            },
            color: whiteColor,
            icon: const Icon(Icons.sync),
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

            CustomFormField(
              title: 'Nilai K',
              filled: false,
              inputType: TextInputType.number,
              controller: controller.jumlahKContoller,
              onValidator: (value) {
                if (value == null ||
                    value.isEmpty ||
                    ![
                      '1',
                      '2',
                      '3',
                      '4',
                      '5',
                      '6',
                      '7',
                      '8',
                      '9',
                      '10',
                    ].contains(value)) {
                  return 'Silakan masukkan angka antara 1 dan 10';
                }

                return null; // Input is valid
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
                      'K adalah jumlah tetangga terdekat yang akan dipertimbangkan untuk menentukan klasifikasi. Pemilihan nilai K yang tepat sangat krusial karena dapat mempengaruhi performa dari algoritma KNN',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              'Data Training & Testing',
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: semiBold,
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            InputDecorator(
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(15),
                  ),
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  hint: Obx(
                    () => Text(
                      controller.komposisi.value.isNotEmpty
                          ? controller.komposisi.value
                          : 'Pilih...',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                  ),
                  isDense: true,
                  isExpanded: true,
                  items: ['Tidak Ada', '60:40', '70:30', '80:20', '90:10']
                      .map((value) {
                    return DropdownMenuItem(
                      value: value,
                      child: Text(
                        value,
                        style: blackTextStyle.copyWith(fontWeight: medium),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) async {
                    controller.komposisi.value = value.toString();
                  },
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            // Text(
            //   'Hasil Prediksi',
            //   style: blackTextStyle.copyWith(
            //     fontSize: 16,
            //     fontWeight: semiBold,
            //   ),
            // ),
            // const SizedBox(
            //   height: 8,
            // ),
            // Obx(
            //   () => Text(
            //     '${controller.hasilPrediksi.value} = ${controller.hasilPrediksiLabel}',
            //     style:
            //         blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 30),
            //   ),
            // ),
            const SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}
