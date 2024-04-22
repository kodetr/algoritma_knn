import 'package:algoritma_knn/features/home/controllers/algoritma_controller.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:algoritma_knn/widgets/result_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class AlgoritmaPage extends GetView<AlgoritmaController> {
  final searchController = TextEditingController(text: '');

  // NotepadModel? selectedNotepads;

  AlgoritmaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ALGORITMA',
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, Routes.TENTANG);
            },
            color: whiteColor,
            icon: const Icon(Icons.help),
            iconSize: 25,
          ),
          IconButton(
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (context) => const SettingDialog());
            },
            color: whiteColor,
            icon: const Icon(Icons.settings),
            iconSize: 25,
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
        ),
        children: [
          const SizedBox(
            height: 30,
          ),
          GridView(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                crossAxisCount: 2,
                childAspectRatio: 1),
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            reverse: false,
            children: [
              ResultItemForm(
                widgetImage: const AssetImage('assets/knn.png'),
                name: 'K-NN',
                onTap: () {
                  if (CacheManager.loadDataClass() != null &&
                      CacheManager.loadDataVariabel() != null &&
                      CacheManager.loadDataTitle() != null) {
                    showDialog(
                        context: context,
                        builder: (context) => const MenuKNNDialog());
                  } else {
                    CustomSnackBar.showToast(context, "Setting terlebih dulu");
                  }
                },
              ),
              ResultItemForm(
                widgetImage: const AssetImage('assets/kmean.png'),
                name: 'K-Means',
                onTap: () {
                  if (CacheManager.loadDataVariabel() != null &&
                      CacheManager.loadDataTitle() != null) {
                    showDialog(
                        context: context,
                        builder: (context) => const MenuKMeansDialog());
                  } else {
                    CustomSnackBar.showToast(context, "Setting terlebih dulu");
                  }
                },
              ),
              ResultItemForm(
                widgetImage: const AssetImage('assets/naive_bayes.png'),
                name: 'Naive Bayes',
                onTap: () {
                  if (CacheManager.loadDataClass() != null &&
                      CacheManager.loadDataVariabel() != null &&
                      CacheManager.loadDataTitle() != null) {
                    showDialog(
                        context: context,
                        builder: (context) => const MenuNaiveBayesDialog());
                  } else {
                    CustomSnackBar.showToast(context, "Setting terlebih dulu");
                  }
                },
              ),
              ResultItemForm(
                widgetImage: const AssetImage('assets/apriori.png'),
                name: 'Apriori',
                onTap: () {
                  if (CacheManager.loadDataAtribut() != null &&
                      CacheManager.loadDataTitle() != null) {
                    showDialog(
                        context: context,
                        builder: (context) => const MenuAprioriDialog());
                  } else {
                    CustomSnackBar.showToast(context, "Setting terlebih dulu");
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingDialog extends StatelessWidget {
  const SettingDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        height: 560,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Project',
                style: blackTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Wrap(
                spacing: 29,
                runSpacing: 25,
                children: [
                  MenuItem(
                    iconUrl: 'assets/title.png',
                    title: 'Judul',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.TITLEINPUT);
                    },
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                'K-NN  |  K-Means  |  Naive Bayes',
                style: blackTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Wrap(
                spacing: 29,
                runSpacing: 25,
                children: [
                  MenuItem(
                    iconUrl: 'assets/variable.png',
                    title: 'Variabel',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.VARIABEL);
                    },
                  ),
                  MenuItem(
                    iconUrl: 'assets/class.png',
                    title: 'Class',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.CLASS);
                    },
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                'Apriori',
                style: blackTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Wrap(
                spacing: 29,
                runSpacing: 25,
                children: [
                  MenuItem(
                    iconUrl: 'assets/variable.png',
                    title: 'Atribut',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.ATRIBUT);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuKNNDialog extends GetView<AlgoritmaController> {
  const MenuKNNDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        height: 230,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Menu',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    MenuItem(
                      iconWidth: 33,
                      iconUrl: 'assets/training.png',
                      title: 'Training',
                      onTap: () {
                        Navigator.pushNamed(context, Routes.TRAINING);
                      },
                    ),
                    MenuItem(
                      iconWidth: 40,
                      iconUrl: 'assets/testing.png',
                      title: 'Testing',
                      onTap: () {
                        Navigator.pushNamed(context, Routes.TESTING);
                      },
                    ),
                    MenuItem(
                      iconWidth: 45,
                      iconUrl: 'assets/prediksi.png',
                      title: 'Processing',
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return SimpleDialog(
                              title: const Text('Processing'),
                              children: <Widget>[
                                SimpleDialogOption(
                                  child: const Text('Prediksi'),
                                  onPressed: () async {
                                    Navigator.pushNamed(
                                        context, Routes.ITEMPREDIKSIK);
                                    CacheManager.removeTestingItem();
                                  },
                                ),
                                SimpleDialogOption(
                                  child: const Text('Performance'),
                                  onPressed: () {
                                    Navigator.pushNamed(
                                        context, Routes.PROCESSING);
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuKMeansDialog extends GetView<AlgoritmaController> {
  const MenuKMeansDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        height: 230,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Menu',
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: semiBold,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Center(
              child: Wrap(
                spacing: 29,
                runSpacing: 25,
                children: [
                  MenuItem(
                    iconWidth: 33,
                    iconUrl: 'assets/training.png',
                    title: 'Data',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.DATAKMEANS);
                    },
                  ),
                  MenuItem(
                    iconWidth: 45,
                    iconUrl: 'assets/prediksi.png',
                    title: 'Processing',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.PROCESSINGKMEANS);
                    },
                  ),
                  // MenuItem(
                  //   iconWidth: 45,
                  //   iconUrl: 'assets/analysis.png',
                  //   title: 'Charts',
                  //   onTap: () {
                  //     Navigator.pushReplacement(
                  //       context,
                  //       MaterialPageRoute(
                  //           builder: (context) => const AnalysisLmeansPage()),
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuAprioriDialog extends GetView<AlgoritmaController> {
  const MenuAprioriDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        height: 360,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Menu',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    MenuItem(
                      iconWidth: 33,
                      iconUrl: 'assets/training.png',
                      title: 'Data',
                      onTap: () {
                        Navigator.pushNamed(context, Routes.DATAAPRIORI);
                      },
                    ),
                    MenuItem(
                      iconWidth: 45,
                      iconUrl: 'assets/table.png',
                      title: 'Tabular',
                      onTap: () {
                        Navigator.pushNamed(context, Routes.TABULARAPRIORI);
                      },
                    ),
                    MenuItem(
                      iconWidth: 45,
                      iconUrl: 'assets/frekuensi.png',
                      title: 'Frekuensi',
                      onTap: () {
                        Navigator.pushNamed(context, Routes.FREKUENSIAPRIORI);
                      },
                    ),
                    MenuItem(
                      iconWidth: 45,
                      iconUrl: 'assets/support.png',
                      title: 'Scaning',
                      onTap: () {
                        Navigator.pushNamed(context, Routes.SCANINGAPRIORI);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuNaiveBayesDialog extends GetView<AlgoritmaController> {
  const MenuNaiveBayesDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        height: 230,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Menu',
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: semiBold,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Center(
              child: Wrap(
                spacing: 29,
                runSpacing: 25,
                children: [
                  MenuItem(
                    iconWidth: 33,
                    iconUrl: 'assets/training.png',
                    title: 'Training',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.TRAININGNAIVEBAYES);
                    },
                  ),
                  // MenuItem(
                  //   iconWidth: 40,
                  //   iconUrl: 'assets/testing.png',
                  //   title: 'Testing',
                  //   onTap: () {
                  //     // Navigator.pushNamed(context, Routes.TESTING);
                  //   },
                  // ),
                  MenuItem(
                    iconWidth: 45,
                    iconUrl: 'assets/prediksi.png',
                    title: 'Processing',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return SimpleDialog(
                            title: const Text('Processing'),
                            children: <Widget>[
                              SimpleDialogOption(
                                child: const Text('Klasifikasi'),
                                onPressed: () async {
                                  Navigator.pushNamed(context,
                                      Routes.ITEMKLASIFIKASINAIVEBAYES);
                                  // CacheManager.removeTestingItem();
                                },
                              ),
                              // SimpleDialogOption(
                              //   child: const Text('Performance'),
                              //   onPressed: () {
                              // Navigator.pushNamed(
                              //     context, Routes.PROCESSING);
                              //   },
                              // ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
