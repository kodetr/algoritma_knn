import 'package:algoritma_knn/features/kmeans/controllers/processing_kmeans_controller.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class ProcessingKmeansPage extends GetView<ProcessingKmeansController> {
  ProcessingKmeansPage({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PROCESSING',
        ),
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
                List<int> numbers = List.generate(20, (index) => index + 1);
                if (value == null || value.isEmpty || numbers.contains(value)) {
                  return 'Silakan masukkan angka antara 1 dan 10';
                }

                return null; // Input is valid
              },
            ),
            const SizedBox(
              height: 10,
            ),
            RichText(
              textAlign: TextAlign.justify,
              text: TextSpan(
                text:
                    'Nilai "K" dalam algoritma K-means adalah jumlah cluster yang ingin Anda temukan dalam data Anda. Dalam K-means, algoritma akan mencoba untuk mempartisi data ke dalam "K" kelompok berbeda (atau cluster) di mana setiap titik data termasuk dalam cluster dengan pusat (centroid) terdekat',
                style: TextStyle(fontSize: 14.0, color: greyColor),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomFillButton(
              title: 'LOAD KMEANS',
              color: purpleColor,
              onPressed: () async {
                if (controller.jumlahKContoller.text.isNotEmpty) {
                  CacheManager.saveKNNJUMLAHK(controller.jumlahKContoller.text);

                  controller.saveLoadKmeans(context);
                } else {
                  CustomSnackBar.showToast(
                      context, "Inputan nilai K belum diisi!");
                }
              },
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
