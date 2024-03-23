import 'package:algoritma_knn/features/settingdata/variable_input_page.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:flutter/material.dart';

class VariablePage extends StatefulWidget {
  const VariablePage({super.key});

  @override
  State<VariablePage> createState() => _VariablePageState();
}

class _VariablePageState extends State<VariablePage> {
  void refreshPage() {
    setState(() {
      print('test');
    });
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
          IconButton(
            onPressed: () {
              setState(() {
                CacheManager.removeVariable();
              });
            },
            color: whiteColor,
            icon: const Icon(Icons.delete),
            iconSize: 25,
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
                      onTap: () {},
                    );
                  },
                ),
        ],
      ),
    );
  }
}
