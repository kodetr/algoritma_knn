import 'package:algoritma_knn/features/naive_bayes/controllers/item_klasifikasi_naive_bayes_controller.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class ItemKlasifikasiNaiveBayesPage
    extends GetView<ItemKlasifikasiNaiveBayesController> {
  final searchController = TextEditingController(text: '');

  // NotepadModel? selectedNotepads;

  ItemKlasifikasiNaiveBayesPage({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'KLASIFIKASI',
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
            Text(
              'Testing',
              style:
                  blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 15),
            ),
            RichText(
              textAlign: TextAlign.justify,
              text: TextSpan(
                text: 'Masukan data testing yang akan di klasifikasi',
                style: TextStyle(fontSize: 14.0, color: greyColor),
              ),
            ),
            const SizedBox(
              height: 20,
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
              height: 30,
            ),
            Text(
              'Probabilitas',
              style:
                  blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 15),
            ),
            RichText(
              textAlign: TextAlign.justify,
              text: TextSpan(
                text:
                    'Menentukan nilai probabilitas dari masing-masing class dan atribut',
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
                          iconWidth: 50,
                          iconUrl: 'assets/probabilitas.png',
                          title: 'Class',
                          onTap: () {
                            controller.saveProbabilitasClass(context);
                          },
                        ),
                        MenuItem(
                          height: 100,
                          width: 100,
                          iconWidth: 50,
                          iconUrl: 'assets/probabilitas.png',
                          title: 'Atribut',
                          onTap: () {
                            controller.saveProbabilitasAtribut(context);
                            // CustomSnackBar.showToast(
                            //     context, "Masih dalam pengembangan");
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomFillButton(
              title: 'RESULT',
              color: purpleColor,
              onPressed: () {
                CustomSnackBar.showToast(context, "Masih dalam pengembangan");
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
