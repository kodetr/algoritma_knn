import 'package:algoritma_knn/features/settingdata/atribut_textfield.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class AtributInputPage extends StatefulWidget {
  const AtributInputPage({super.key, required this.onPop});

  final Function() onPop;

  @override
  State<AtributInputPage> createState() => _AtributInputPageState();
}

class _AtributInputPageState extends State<AtributInputPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  SQLHelper database = SQLHelper.instance;
  final List listAtribut = [""];

  saveDataAtribut(BuildContext context, List<dynamic> listlabel) async {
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
    CustomSnackBar.showToast(context, "Berhasil disimpan");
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
              if (_formKey.currentState?.validate() ?? false) {
                saveDataAtribut(context, listAtribut);
                CacheManager.saveDataAtribut(listAtribut);
                widget.onPop();
                Navigator.pop(context);
              }
            },
            color: whiteColor,
            icon: const Icon(Icons.save),
            iconSize: 25,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: listAtribut.length,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
                itemBuilder: (context, index) {
                  bool isLast = index == listAtribut.length - 1;

                  return Row(
                    children: [
                      Expanded(
                        child: AtributTextfield(
                          key: UniqueKey(),
                          initialValue: listAtribut[index],
                          onChanged: (value) => listAtribut[index] = value,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () => setState(() {
                          isLast
                              ? listAtribut.add('')
                              : listAtribut.removeAt(index);
                        }),
                        child: Container(
                          margin: const EdgeInsets.only(top: 30),
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: isLast ? Colors.green : Colors.red,
                          ),
                          child: Icon(
                            isLast ? Icons.add : Icons.remove,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(
                  height: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
