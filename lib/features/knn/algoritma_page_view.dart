import 'package:algoritma_knn/features/knn/controllers/algoritma_controller.dart';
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
                      CacheManager.loadDataTitle() != null &&
                      CacheManager.loadDataTitle() != null) {
                    showDialog(
                        context: context,
                        builder: (context) => const MenuProcessingDialog());
                  } else {
                    CustomSnackBar.showToast(context, "Setting terlebih dulu");
                  }
                },
              ),
              ResultItemForm(
                widgetImage: const AssetImage('assets/kmean.png'),
                name: 'K-Means',
                onTap: () {},
              ),
              ResultItemForm(
                widgetImage: const AssetImage('assets/apriori.png'),
                name: 'Apriori',
                onTap: () {},
              ),
              ResultItemForm(
                widgetImage: const AssetImage('assets/profile.png'),
                name: 'Developer',
                onTap: () {
                  Navigator.pushNamed(context, Routes.TENTANG);
                },
              ),
            ],
          ),

          // const SizedBox(
          //   height: 14,
          // ),
          // CustomFormField(
          //   title: 'Cari sesuai data...',
          //   isShowTitle: false,
          //   controller: searchController,
          // ),
          // const SizedBox(
          //   height: 40,
          // ),
          // Text(
          //   'Data List',
          //   style: blackTextStyle.copyWith(
          //     fontSize: 16,
          //     fontWeight: semiBold,
          //   ),
          // ),
          // const SizedBox(
          //   height: 14,
          // ),
          // Wrap(
          //   spacing: 17,
          //   runSpacing: 17,
          //   children: state.notepads.map((dataNotepads) {
          //     return GestureDetector(
          //       onTap: () {
          //         selectedNotepads = dataNotepads;
          //       },
          //       child: DataNotepadItem(
          //         dataNotepad: dataNotepads,
          //         isSelected: dataNotepads.id == selectedNotepads?.id,
          //       ),
          //     );
          //   }).toList(),
          // ),
          // ListView.builder(
          //   physics: const BouncingScrollPhysics(),
          //   scrollDirection: Axis.vertical,
          //   shrinkWrap: true,
          //   itemCount: 3,
          //   itemBuilder: (context, index) {
          //     // Kehamilan k = controller.all[index];

          //     return ResultListExpenable(
          //       widget: ExpansionTile(
          //         textColor: Colors.white,
          //         collapsedTextColor: Colors.white,
          //         leading: Container(
          //           width: 50,
          //           height: 100,
          //           decoration: BoxDecoration(
          //             border: Border.all(width: 2),
          //             shape: BoxShape.circle,
          //             color: Colors.blue,
          //           ),
          //           child: const Column(
          //             crossAxisAlignment: CrossAxisAlignment.center,
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: <Widget>[
          //               Text('1'),
          //             ],
          //           ),
          //         ),
          //         title: Text(
          //           'Penerapan baik benar',
          //           style: blackTextStyle.copyWith(
          //             fontSize: 14,
          //             fontWeight: FontWeight.w900,
          //           ),
          //         ),
          //         subtitle: Text(
          //           'Est quis ex nulla veniam ullamco mollit ipsum qui deserunt et.',
          //           style: blackTextStyle.copyWith(
          //             fontSize: 11,
          //             fontWeight: medium,
          //           ),
          //         ),
          //         shape: const Border(
          //           bottom: BorderSide.none,
          //           top: BorderSide.none,
          //         ),
          //         children: [
          //           ResultProcessing(
          //             judul: 'as',
          //             deskripsi: 'asa',
          //             onTapDetail: () async {
          //               // showDialog(
          //               //     context: context,
          //               //     builder: (context) =>
          //               //         const TabelDataTrainingDialog());

          //               // print(await controller.readDataHistory());
          //               for (var element
          //                   in await controller.readDataHistoryTraining()) {
          //                 print(element['class']);
          //               }
          //             },
          //           )
          //         ],
          //       ),
          //     );
          //   },
          // ),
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
                    iconUrl: 'assets/title.png',
                    title: 'Judul',
                    onTap: () {
                      Navigator.pushNamed(context, Routes.TITLEINPUT);
                    },
                  ),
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
            ),
          ],
        ),
      ),
    );
  }
}

class MenuProcessingDialog extends GetView<AlgoritmaController> {
  const MenuProcessingDialog({Key? key}) : super(key: key);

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
    );
  }
}



// class TabelDataTrainingDialog extends GetView<ProcessingController> {
//   const TabelDataTrainingDialog({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.zero,
//       alignment: Alignment.bottomCenter,
//       content: Container(
//         height: 530,
//         width: MediaQuery.of(context).size.width,
//         padding: const EdgeInsets.all(30),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(40),
//           color: lightBackgroundColor,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'DATA TRAINING',
//               style: blackTextStyle.copyWith(
//                 fontSize: 16,
//                 fontWeight: semiBold,
//               ),
//             ),
//             const SizedBox(
//               height: 30,
//             ),
//             // Center(
//             //   child: Wrap(
//             //     spacing: 29,
//             //     runSpacing: 25,
//             //     children: [
//             //       SingleChildScrollView(
//             //           child: FutureBuilder(
//             //         future: controller.getAllDataProcessing(),
//             //         builder: (context, snapshot) {
//             //           if (snapshot.data != null) {
//             //             return Container();
//             //           } else {
//             //             return DataTable(
//             //               columns: const [],
//             //               rows: const [],
//             //             );
//             //           }
//             //         },
//             //       ))
//             //     ],
//             //   ),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }
// }
