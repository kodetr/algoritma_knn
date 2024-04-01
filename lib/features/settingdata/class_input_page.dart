import 'package:algoritma_knn/features/settingdata/class_textfield.dart';
import 'package:algoritma_knn/helper/sql_helper.dart';
import 'package:algoritma_knn/shared/snackbar.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/until/constanta.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class ClassInputPage extends StatefulWidget {
  const ClassInputPage({super.key, required this.onPop});

  final Function() onPop;

  @override
  State<ClassInputPage> createState() => _ClassInputPageState();
}

class _ClassInputPageState extends State<ClassInputPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  SQLHelper database = SQLHelper.instance;
  final List listClass = [''];

  saveDataClass(BuildContext context, List<dynamic> listlabel) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      await txn.delete(TBLCLASS);
      await txn.delete(TBLTESTING);
      await txn.delete(TBLTRAINING);

      for (var element in listlabel) {
        txn.insert(
          TBLCLASS,
          {
            "label_class": element,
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
        title: const Text('CLASS'),
        actions: [
          IconButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                saveDataClass(context, listClass);
                CacheManager.saveDataClass(listClass);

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
                itemCount: listClass.length,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
                itemBuilder: (context, index) {
                  bool isLast = index == listClass.length - 1;

                  return Row(
                    children: [
                      Expanded(
                        child: ClassTextfield(
                          key: UniqueKey(),
                          initialValue: listClass[index],
                          onChanged: (value) => listClass[index] = value,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () => setState(() {
                          isLast
                              ? listClass.add('')
                              : listClass.removeAt(index);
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
