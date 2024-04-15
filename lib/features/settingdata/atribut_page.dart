import 'dart:convert';

import 'package:algoritma_knn/features/settingdata/atribut_input_page.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:algoritma_knn/until/excel_to_json.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class AtributPage extends StatefulWidget {
  const AtributPage({super.key});

  @override
  State<AtributPage> createState() => _AtributPageState();
}

class _AtributPageState extends State<AtributPage> {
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

    CacheManager.saveDataAtribut(listData);

    setState(() {
      CacheManager.loadDataAtribut();
      saveDataAtribut(CacheManager.loadDataAtribut()!);
    });
  }

  saveDataAtribut(List<dynamic> listlabel) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      await txn.delete(TBLATRIBUT);
      // await txn.delete(TBLDATAKMEANS);

      for (var element in listlabel) {
        await txn.insert(
          TBLATRIBUT,
          {
            "atribut": element,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
    CustomSnackBar.showToast(context, "Berhasil diimport");
    // Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ATRIBUT'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => AtributInputPage(onPop: refreshPage)),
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
                  child: Text('Excel'),
                ),
              );
              list.add(
                const PopupMenuItem(
                  value: 2,
                  child: Text('Delete'),
                ),
              );
              return list;
            },
            onSelected: (value) async {
              if (value == 1) {
                addExceltoDB();
              } else if (value == 2) {
                CacheManager.removeAtribut();
                setState(() {
                  CacheManager.loadDataAtribut();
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
            'List Data Atribut',
            style: blackTextStyle.copyWith(
              fontSize: 16,
              fontWeight: semiBold,
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          CacheManager.loadDataAtribut() == null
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
                  itemCount: CacheManager.loadDataAtribut()?.length,
                  itemBuilder: (context, index) {
                    return MenuItem(
                      width: 120,
                      height: 120,
                      iconUrl: 'assets/variable.png',
                      iconWidth: 50,
                      title: CacheManager.loadDataAtribut()?.elementAt(index),
                      // phone: '${pasien.noHPNoWa}',
                      onTap: () {},
                    );
                  },
                ),
        ],
      ),
    );
  }
}
