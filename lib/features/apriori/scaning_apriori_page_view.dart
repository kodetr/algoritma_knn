import 'package:algoritma_knn/features/apriori/controllers/scaning_apriori_controller.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class ScaningAprioriPage extends GetView<ScaningAprioriController> {
  final searchController = TextEditingController(text: '');

  ScaningAprioriPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SCANING DATASET',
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
                List<int> numbers = List.generate(6, (index) => index + 1);
                if (value == null || value.isEmpty || numbers.contains(value)) {
                  return 'Silakan masukkan angka antara 1 dan 3';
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
                      'Nilai "K" dalam Apriori menunjukkan jumlah item dalam itemset: \nK=1 berarti kita sedang melihat itemset yang terdiri dari satu item (single-item itemsets). \nK=2 berarti kita melihat itemset yang terdiri dari dua item (pair-item itemsets), dan seterusnya.',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'SCANNING',
              color: purpleColor,
              onPressed: () {
                CacheManager.saveKNNJUMLAHK(controller.jumlahKContoller.text);

                if (controller.jumlahKContoller.text.isNotEmpty) {
                  if (int.parse(controller.jumlahKContoller.text) <= 3) {
                    controller.scaningDataset(context);
                  } else {
                    CustomSnackBar.showToast(context, "Nilai K harus 1 - 3!");
                  }
                } else {
                  CustomSnackBar.showToast(
                      context, "Inputan nilai K belum diisi!");
                }
              },
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'SUPPORT & CONFIDENCE',
              color: purpleColor,
              onPressed: () {
                Navigator.pushNamed(
                    context, Routes.TABELSUPPORTCONFIDENCEAPRIORI);
              },
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'RULES',
              color: purpleColor,
              onPressed: () {
                Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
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
