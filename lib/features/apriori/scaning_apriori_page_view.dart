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
            CustomFormField(
              title: 'Support',
              filled: false,
              inputType: TextInputType.number,
              controller: controller.supportContoller,
              onValidator: (value) {
                List<int> numbers = List.generate(100, (index) => index + 1);
                if (value == null || value.isEmpty || numbers.contains(value)) {
                  return 'Range 1 sampai 100, tanpa simbol %';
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
                      'Range suport antara 1% sampai 100%, inputkan dalam bentuk bilangan bulat dan tanpa menggunakan simbol %',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFormField(
              title: 'Confidence',
              filled: false,
              inputType: TextInputType.number,
              controller: controller.confidanceContoller,
              onValidator: (value) {
                List<double> numbers = List.generate(2, (index) => index + 1);
                if (value == null || value.isEmpty || numbers.contains(value)) {
                  return 'Range Confidence antara 0.1 sampai 1.0 ';
                }

                return null;
              },
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'SUPPORT & CONFIDENCE',
              color: purpleColor,
              onPressed: () {
                if (controller.supportContoller.text.isNotEmpty &&
                    controller.confidanceContoller.text.isNotEmpty) {
                  CacheManager.saveSupport(controller.supportContoller.text);
                  CacheManager.saveConfidenct(
                      controller.confidanceContoller.text);
                  Navigator.pushNamed(
                      context, Routes.TABELSUPPORTCONFIDENCEAPRIORI);
                } else {
                  CustomSnackBar.showToast(context, "Inputan belum diisi!");
                }
              },
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFormField(
              title: 'Confidence Terbaik',
              filled: false,
              inputType: TextInputType.number,
              controller: controller.confidanceTerbaikContoller,
              onValidator: (value) {
                List<double> numbers = List.generate(2, (index) => index + 1);
                if (value == null || value.isEmpty || numbers.contains(value)) {
                  return 'Range Confidence antara 0.1 sampai 1.0 ';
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
                  text: 'Batas Confidance Rule Terbaik',
                  style: TextStyle(fontSize: 14.0, color: greyColor),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustomFillButton(
              title: 'RULES',
              color: purpleColor,
              onPressed: () {
                if (controller.supportContoller.text.isNotEmpty &&
                    controller.confidanceContoller.text.isNotEmpty) {
                  CacheManager.saveSupport(controller.supportContoller.text);
                  CacheManager.saveConfidenct(
                      controller.confidanceContoller.text);
                  CacheManager.saveConfidenctTerbaik(
                      controller.confidanceTerbaikContoller.text);

                  if (controller.jumlahKContoller.text == '2') {
                    _showOptionDialogItemset2(context);
                  } else if (controller.jumlahKContoller.text == '3') {
                    _showOptionDialogItemset3(context);
                  } else {
                    CustomSnackBar.showToast(
                        context, "Roles tidak bisa di K=1!");
                  }
                } else {
                  CustomSnackBar.showToast(context, "Inputan belum diisi!");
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

  void _showOptionDialogItemset2(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Kombinasi'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                GestureDetector(
                  child: const Text('AB => AB Default'),
                  onTap: () {
                    CacheManager.saveItemSet('AB');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
                const Padding(padding: EdgeInsets.all(8.0)),
                GestureDetector(
                  child: const Text('AB => BA'),
                  onTap: () {
                    CacheManager.saveItemSet('BA');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI,
                        arguments: 1);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showOptionDialogItemset3(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext contextx) {
        return AlertDialog(
          title: const Text('Kombinasi'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                GestureDetector(
                  child: const Text('AB => C Default'),
                  onTap: () {
                    CacheManager.saveItemSet('AB_C');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
                const Padding(padding: EdgeInsets.all(8.0)),
                GestureDetector(
                  child: const Text('BC => A'),
                  onTap: () {
                    CacheManager.saveItemSet('BC_A');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
                const Padding(padding: EdgeInsets.all(8.0)),
                GestureDetector(
                  child: const Text('AC => B'),
                  onTap: () {
                    CacheManager.saveItemSet('AC_B');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
                const Padding(padding: EdgeInsets.all(8.0)),
                GestureDetector(
                  child: const Text('A => BC'),
                  onTap: () {
                    CacheManager.saveItemSet('A_BC');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
                const Padding(padding: EdgeInsets.all(8.0)),
                GestureDetector(
                  child: const Text('B => CA'),
                  onTap: () {
                    CacheManager.saveItemSet('B_CA');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
                const Padding(padding: EdgeInsets.all(8.0)),
                GestureDetector(
                  child: const Text('C => BA'),
                  onTap: () {
                    CacheManager.saveItemSet('C_BA');
                    Navigator.pushNamed(context, Routes.TABELRULSAPRIORI);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
