import 'package:algoritma_knn/features/knn/controllers/processing_controller.dart';
import 'package:algoritma_knn/pages/webview_page%20copy.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class ProcessingPage extends GetView<ProcessingController> {
  ProcessingPage({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PROCESSING',
        ),
        actions: [
          //   IconButton(
          //     onPressed: () async {
          // List<Map<String, dynamic>> cekTrening =
          //     await controller.readDataTesting();

          // if (controller.komposisi.value == 'Tidak Ada') {
          //   if (cekTrening.length == 1) {
          // await controller.saveDistanceItem(context);
          //   } else {
          //     CustomSnackBar.showToast(context,
          //         "Tidak bisa di prediksi karena data Testing lebih dari satu");
          //   }
          // } else {
          //   await controller.saveDistanceMultiple(context);
          // }

          // CacheManager.saveKNNJUMLAHK(controller.jumlahKContoller.text);
          // CacheManager.saveKomposisi(controller.komposisi.value);
          //   },
          //   color: whiteColor,
          //   icon: const Icon(Icons.sync),
          //   iconSize: 25,
          // ),
          IconButton(
            onPressed: () {
              // Navigator.pushNamed(context, '/webview',
              //     arguments: WebViewPage(urlWeb: INFOKNN));
              // Navigator.pushNamed(context, WebViewPage(urlWeb: INFOKNN));
            },
            color: whiteColor,
            icon: const Icon(Icons.help),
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
            Text(
              'Normalisasi',
              style:
                  blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 15),
            ),
            RichText(
              textAlign: TextAlign.justify,
              text: TextSpan(
                text:
                    'Melakukan perhitungan Normalisasi Data guna untuk menyelaraskan data dengan interval angka 0-1',
                style: TextStyle(fontSize: 14.0, color: greyColor),
              ),
            ),

            const SizedBox(
              height: 20,
            ),
            Container(
              height: 170,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: lightBackgroundColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Wrap(
                      spacing: 50,
                      children: [
                        MenuItem(
                          height: 100,
                          width: 100,
                          iconWidth: 33,
                          iconUrl: 'assets/training.png',
                          title: 'Training',
                          onTap: () {
                            controller.saveNorTraining(context);
                          },
                        ),
                        MenuItem(
                          height: 100,
                          width: 100,
                          iconWidth: 40,
                          iconUrl: 'assets/testing.png',
                          title: 'Testing',
                          onTap: () {
                            controller.saveNorTesting(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            CustomFillButton(
              title: 'Euclidean Distance',
              color: purpleColor,
              onPressed: () async {
                controller.saveNorEuclideanDistance(context);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  text:
                      'Menghitung Euclidean Distance pada masing-masing data uji',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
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
                if (controller.jumlahKContoller.text.isNotEmpty) {
                  CacheManager.saveKNNJUMLAHK(controller.jumlahKContoller.text);
                  Navigator.pushNamed(context, Routes.EUCLIDEANNILAIK);
                } else {
                  CustomSnackBar.showToast(
                      context, "Inputan nilai K belum diisi!");
                }
              },
            ),
            const SizedBox(
              height: 25,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  text:
                      'Ambil jumlah kelas terbanyak dari nilai k yang sudah di tentukan untuk hasil prediksi',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            CustomFillButton(
              title: 'PREDIKSI',
              color: purpleColor,
              onPressed: () async {
                Navigator.pushNamed(context, Routes.PREDIKSI);
              },
            ),

            const SizedBox(
              height: 25,
            ),
            CustomFillButton(
              title: 'CONFUSION & PERFORMANCE',
              color: purpleColor,
              onPressed: () async {
                Navigator.pushNamed(context, Routes.CONFUSION);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  text:
                      'Confusion Matrix, atau Matriks Kebingungan, adalah sebuah tabel yang sering digunakan untuk menggambarkan kinerja model klasifikasi pada set data uji untuk yang mana nilai sebenarnya diketahui. Confusion Matrix membantu menyediakan wawasan mendalam tentang seberapa baik model memprediksi dan jenis kesalahan apa yang dibuat oleh model.',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // Text(
            //   'Uji Performa',
            //   style: blackTextStyle.copyWith(
            //     fontSize: 16,
            //     fontWeight: semiBold,
            //   ),
            // ),
            // const SizedBox(
            //   height: 8,
            // ),
            // InputDecorator(
            //   decoration: const InputDecoration(
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.all(
            //         Radius.circular(15),
            //       ),
            //     ),
            //   ),
            //   child: DropdownButtonHideUnderline(
            //     child: DropdownButton(
            //       hint: Obx(
            //         () => Text(
            //           controller.komposisi.value.isNotEmpty
            //               ? controller.komposisi.value
            //               : 'Pilih...',
            //           style: blackTextStyle.copyWith(
            //             fontWeight: medium,
            //           ),
            //         ),
            //       ),
            //       isDense: true,
            //       isExpanded: true,
            //       items: ['Tidak Ada', '60:40', '70:30', '80:20', '90:10']
            //           .map((value) {
            //         return DropdownMenuItem(
            //           value: value,
            //           child: Text(
            //             value,
            //             style: blackTextStyle.copyWith(fontWeight: medium),
            //           ),
            //         );
            //       }).toList(),
            //       onChanged: (value) async {
            //         controller.komposisi.value = value.toString();
            //       },
            //     ),
            //   ),
            // ),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            //   child: RichText(
            //     textAlign: TextAlign.justify,
            //     text: TextSpan(
            //       text:
            //           'Exp: Jika menerapkan dengan rasio 70% : 30% maksudnya 70% training dan 30% testing, data dibagi berdasarkan banyak data dari tabel Training',
            //       style: TextStyle(fontSize: 14.0, color: greyColor),
            //     ),
            //   ),
            // ),
            // const SizedBox(
            //   height: 30,
            // ),
            // const CustomFillButton(
            //   title: 'UJI',
            //   color: Color(0xff020518),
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
