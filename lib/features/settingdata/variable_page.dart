import 'dart:convert';

import 'package:algoritma_knn/features/settingdata/variable_input_page.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:algoritma_knn/until/excel_to_json.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class VariablePage extends StatefulWidget {
  const VariablePage({super.key});

  @override
  State<VariablePage> createState() => _VariablePageState();
}

class _VariablePageState extends State<VariablePage> {
  SQLHelper database = SQLHelper.instance;
  final List listVariabel = [""];

  void refreshPage() {
    setState(() {
      print('test');
    });
  }

  void addExceltoDB() async {
    String? excel = await ExcelToJson().convert();
    var data = jsonDecode(excel!);
    List list = data['Sheet1'];
    List<String> listData = [];
    for (var element in list.elementAt(0).keys) {
      if (element != 'class') {
        listData.add(element);
      }
    }

    CacheManager.saveDataVariabel(listData);

    setState(() {
      CacheManager.loadDataVariabel();
      saveDataVariabel(CacheManager.loadDataVariabel()!);
    });
  }

  saveDataVariabel(List<dynamic> listlabel) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      await txn.delete(TBLVAR);
      await txn.delete(TBLDATAKMEANS);
      await txn.delete(TBLTRAININGNAIVEBAYES);

      for (var element in listlabel) {
        await txn.insert(
          TBLVAR,
          {
            "label_var": element,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
    CustomSnackBar.showToast(context, "Berhasil disimpan");
    // Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VARIABEL'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        VariableInputPage(onPop: refreshPage)),
              );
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
                  child: Text('Delete All'),
                ),
              );
              return list;
            },
            onSelected: (value) async {
              if (value == 1) {
                setState(() {
                  CacheManager.loadDataVariabel();
                  saveDataVariabel(CacheManager.loadDataVariabel()!);
                });
              } else if (value == 2) {
                addExceltoDB();
              } else if (value == 3) {
                CacheManager.removeVariable();
                setState(() {
                  CacheManager.loadDataVariabel();
                });
              }
            },
          ),
        ],
      ),
      body: ListView(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(), // animasi scrol
        padding: const EdgeInsets.symmetric(
          vertical: 8.0,
          horizontal: 24,
        ),
        children: [
          buildResult(),
          const SizedBox(
            height: 274,
          ),
        ],
      ),
    );
  }

  Widget buildResult() {
    return Container(
      margin: const EdgeInsets.only(
        top: 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'List Data Variabel',
            style: blackTextStyle.copyWith(
              fontSize: 16,
              fontWeight: semiBold,
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          CacheManager.loadDataVariabel() == null
              ? const Center(
                  child: Text("Tidak ada data"),
                )
              : GridView.builder(
                  physics:
                      const NeverScrollableScrollPhysics(), //  biar bisa scrole di luar pengaturan ini
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisSpacing: 17,
                      crossAxisSpacing: 17,
                      crossAxisCount: 2,
                      childAspectRatio: 1),
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  reverse: false,
                  itemCount: CacheManager.loadDataVariabel()?.length,
                  itemBuilder: (context, index) {
                    return MenuItem(
                      width: 120,
                      height: 120,
                      iconUrl: 'assets/variable.png',
                      iconWidth: 50,
                      title: CacheManager.loadDataVariabel()?.elementAt(index),
                      // phone: '${pasien.noHPNoWa}',
                      onTap: () {
                        showDialog<String>(
                            context: context,
                            builder: (BuildContext context) => AlertDialog(
                                  title: const Text('Informasi'),
                                  content: const Text('Yakin hapus!'),
                                  actions: <Widget>[
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Tidak'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          CacheManager.loadDataVariabel()!
                                              .removeAt(index);
                                          CacheManager.loadDataVariabel();
                                        });
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Iya'),
                                    ),
                                  ],
                                ));
                      },
                    );
                  },
                ),
        ],
      ),
    );
  }
}
