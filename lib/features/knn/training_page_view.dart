import 'dart:convert';

import 'package:algoritma_knn/features/knn/controllers/training_controller.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/excel_to_json.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:pluto_grid/pluto_grid.dart';

class TrainingPage extends GetView<TrainingController> {
  const TrainingPage({super.key});
  // final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TRAINING',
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
          PopupMenuButton(
            color: Colors.white,
            position: PopupMenuPosition.under,
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) {
              List<PopupMenuEntry> list = [];
              list.add(
                const PopupMenuItem(
                  value: 1,
                  child: Text('Save'),
                ),
              );
              list.add(
                const PopupMenuItem(
                  value: 2,
                  child: Text('Excel'),
                ),
              );
              list.add(
                const PopupMenuItem(
                  value: 3,
                  child: Text('Delete'),
                ),
              );

              return list;
            },
            onSelected: (value) async {
              if (value == 1) {
                List<Map<String, dynamic>> modifiedData =
                    controller.stateManager!.rows.map((PlutoRow row) {
                  return row.cells.map((key, value) {
                    return MapEntry(key, value.value); // Dapatkan nilai sel
                  });
                }).toList();
                // print(modifiedData);

                controller.saveDataTraining(context, modifiedData);

                //! for (var element in modifiedData) {
                //!   // print(element['X']); // mengambil data X
                //!   // print(element.keys.elementAt(0)); // mengambil kolom

                //!   element.forEach((key, value) {
                //!     print(key);
                //!   });
                //! }
              } else if (value == 2) {
                var excel = await ExcelToJson().convert();
                var data = jsonDecode(excel!);
                List list = data['Sheet1'];
                List<Map<String, dynamic>> listData = [];
                for (var element in list) {
                  listData.add(element);
                }

                controller.saveDataTraining(context, listData);
              } else if (value == 3) {
                controller.stateManager!.removeCurrentRow();
              }
            },
          ),
        ],
      ),
      body: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder(
            future:
                Future.wait([controller.getDBLabel(), controller.getDBClass()]),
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
                  final columnClassList = snapshot.data![1];

                  List<PlutoColumn> columnsAll = [];
                  List<PlutoColumn> columnsLabels =
                      controller.getColumnsLabels(columnVar);
                  List<PlutoColumn> columnsClass = [
                    PlutoColumn(
                      title: 'Class',
                      field: 'class',
                      type: PlutoColumnType.select(columnClassList),
                    ),
                    // PlutoColumn(
                    //   title: 'CLASS VALUE',
                    //   field: 'class_value',
                    //   type: PlutoColumnType.number(),
                    // ),
                  ];

                  columnsAll.addAll(columnsLabels);
                  columnsAll.addAll(columnsClass);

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
          )),

      // Form(
      //   key: _formKey,
      //   child: ListView(
      //     shrinkWrap: true,
      //     padding: const EdgeInsets.symmetric(
      //       horizontal: 24,
      //     ),
      //     children: [
      //       const SizedBox(
      //         height: 30,
      //       ),
      //       CustomFormField(
      //         readOnly: true,
      //         title: 'Judul',
      //         filled: true,
      //         controller: controller.titleContoller,
      //       ),
      //       const SizedBox(
      //         height: 10,
      //       ),
      //       CustomFormField(
      //         filled: true,
      //         readOnly: true,
      //         title: 'Deskripsi',
      //         controller: controller.descContoller,
      //       ),
      //       const SizedBox(
      //         height: 10,
      //       ),
      //       Text(
      //         'Nama Class',
      //         style: blackTextStyle.copyWith(
      //           fontWeight: semiBold,
      //         ),
      //       ),
      //       const SizedBox(
      //         height: 8,
      //       ),
      //       InputDecorator(
      //         decoration: const InputDecoration(
      //           border: OutlineInputBorder(
      //             borderRadius: BorderRadius.all(
      //               Radius.circular(15),
      //             ),
      //           ),
      //         ),
      //         child: DropdownButtonHideUnderline(
      //           child: DropdownButton(
      //             hint: Obx(
      //               () => Text(
      //                 controller.namaClass.value.isNotEmpty
      //                     ? controller.namaClass.value
      //                     : 'Pilih...',
      //                 style: blackTextStyle.copyWith(
      //                   fontWeight: medium,
      //                 ),
      //               ),
      //             ),
      //             isDense: true,
      //             isExpanded: true,
      //             items: CacheManager.loadDataClass()?.map((value) {
      //               return DropdownMenuItem(
      //                 value: value,
      //                 child: Text(
      //                   value,
      //                   style: blackTextStyle.copyWith(fontWeight: medium),
      //                 ),
      //               );
      //             }).toList(),
      //             onChanged: (value) async {
      //               controller.namaClass.value = value.toString();

      //               print(CacheManager.loadDataClass()
      //                   ?.indexOf(value.toString()));
      //               // PrefKehamilan.savePernahGagalMelahirkan(value.toString());
      //             },
      //           ),
      //         ),
      //       ),
      //       const SizedBox(
      //         height: 20,
      //       ),

      //       // FutureBuilder<List<Map<String, dynamic>>>(
      //       //   future: controller.getAllDataVARIABEL(),
      //       //   builder: (context, snapshot) {
      //       //     return ListView.builder(
      //       //       shrinkWrap: true,
      //       //       itemCount: snapshot.data!.length,
      //       //       itemBuilder: (context, index) {
      //       //         return CustomFormField(
      //       //           title: 'Variabel',
      //       //           inputType: TextInputType.number,
      //       //           controller: controller.valueVariabel[index],
      //       //         );
      //       //       },
      //       //     );
      //       //   },
      //       // ),

      //       // //

      //       const SizedBox(
      //         height: 8,
      //       ),

      //       // InputDecorator(
      //       //   decoration: const InputDecoration(
      //       //     border: OutlineInputBorder(
      //       //       borderRadius: BorderRadius.all(
      //       //         Radius.circular(15),
      //       //       ),
      //       //     ),
      //       //   ),
      //       //   child: DropdownButtonHideUnderline(
      //       //       child: DropdownButton(
      //       //     hint: Obx(
      //       //       () => Text(
      //       //         controller.namaVariabel.value.isNotEmpty
      //       //             ? controller.namaVariabel.value
      //       //             : 'Pilih...',
      //       //         style: blackTextStyle.copyWith(
      //       //           fontWeight: medium,
      //       //         ),
      //       //       ),
      //       //     ),
      //       //     isDense: true,
      //       //     isExpanded: true,
      //       //     items: CacheManager.loadDataVariabel()?.map((value) {
      //       //       return DropdownMenuItem(
      //       //         value: value,
      //       //         child: Text(
      //       //           value,
      //       //           style: blackTextStyle.copyWith(fontWeight: medium),
      //       //         ),
      //       //       );
      //       //     }).toList(),
      //       //     onChanged: (value) async {
      //       //       controller.namaVariabel.value = value.toString();
      //       //       print(controller.namaVariabel.value);
      //       //       // PrefKehamilan.savePernahGagalMelahirkan(value.toString());
      //       //     },
      //       //   )),
      //       // ),
      //       // Obx(() => controller.namaVariabel.value != ''
      //       //     ? Column(
      //       //         crossAxisAlignment: CrossAxisAlignment.start,
      //       //         children: [
      //       //           ListView.separated(
      //       //             physics: const NeverScrollableScrollPhysics(),
      //       //             scrollDirection: Axis.vertical,
      //       //             shrinkWrap: true,
      //       //             itemCount: listVariabel.length,
      //       //             padding: const EdgeInsets.symmetric(vertical: 15),
      //       //             itemBuilder: (context, index) {
      //       //               bool isLast = index == listVariabel.length - 1;

      //       //               return Row(
      //       //                 children: [
      //       //                   Expanded(
      //       //                     child: ProcessingTextfield(
      //       //                       key: UniqueKey(),
      //       //                       initialValue: listVariabel[index],
      //       //                       // onChanged: (value) {
      //       //                       //   debounce(listVariabel[index], (_) {
      //       //                       //     listVariabel[index] = value;
      //       //                       //   }, time: const Duration(milliseconds: 500));
      //       //                       // },
      //       //                       onChanged: (value) =>
      //       //                           listVariabel[index] = value,
      //       //                     ),
      //       //                   ),
      //       //                   const SizedBox(width: 10),
      //       //                   GestureDetector(
      //       //                     onTap: () => isLast
      //       //                         ? listVariabel.add('')
      //       //                         : listVariabel.removeAt(index),
      //       //                     child: Container(
      //       //                       margin: const EdgeInsets.only(top: 30),
      //       //                       width: 50,
      //       //                       height: 50,
      //       //                       decoration: BoxDecoration(
      //       //                         borderRadius: BorderRadius.circular(15),
      //       //                         color: isLast ? Colors.green : Colors.red,
      //       //                       ),
      //       //                       child: Icon(
      //       //                         isLast ? Icons.add : Icons.remove,
      //       //                         color: Colors.white,
      //       //                       ),
      //       //                     ),
      //       //                   ),
      //       //                 ],
      //       //               );
      //       //             },
      //       //             separatorBuilder: (context, index) => const SizedBox(
      //       //               height: 20,
      //       //             ),
      //       //           ),
      //       //           const SizedBox(
      //       //             height: 50,
      //       //           )
      //       //         ],
      //       //       )
      //       //     : Container()),
      //     ],
      //   ),
      // ),
    );
  }
}
