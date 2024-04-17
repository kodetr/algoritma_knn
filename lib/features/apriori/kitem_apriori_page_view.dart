import 'package:algoritma_knn/features/apriori/controllers/kitem_apriori_controller.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class KItemAprioriPage extends GetView<KItemAprioriController> {
  final searchController = TextEditingController(text: '');

  KItemAprioriPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ITEMSET',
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
                      'Nilai "K" dalam Apriori menunjukkan jumlah item dalam itemset: \nK=1 berarti kita sedang melihat itemset yang terdiri dari satu item (single-item itemsets). \nK=2 berarti kita melihat itemset yang terdiri dari dua item (pair-item itemsets), dan seterusnya.',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFormField(
              title: 'Itemset',
              filled: false,
              inputType: TextInputType.number,
              controller: controller.itemsetContoller,
            ),
            const SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  text: 'Menentukan frekuensi itemset',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'PROCESSING',
              color: purpleColor,
              onPressed: () {
                if (controller.jumlahKContoller.text.isNotEmpty) {
                  CacheManager.saveKNNJUMLAHK(controller.jumlahKContoller.text);
                  CacheManager.saveItemSet(controller.itemsetContoller.text);

                  controller.btntest();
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
