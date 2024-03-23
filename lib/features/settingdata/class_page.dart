import 'package:algoritma_knn/features/settingdata/class_input_page.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/menu_item.dart';
import 'package:flutter/material.dart';

class ClassPage extends StatefulWidget {
  const ClassPage({super.key});

  @override
  State<ClassPage> createState() => _ClassPagePageState();
}

class _ClassPagePageState extends State<ClassPage> {
  void refreshPage() {
    setState(() {
      print('test');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CLASS'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ClassInputPage(onPop: refreshPage)),
              );
            },
            color: whiteColor,
            icon: const Icon(Icons.add),
            iconSize: 25,
          ),
          IconButton(
            onPressed: () {
              setState(() {
                CacheManager.removeClass();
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
            'List Data Class',
            style: blackTextStyle.copyWith(
              fontSize: 16,
              fontWeight: semiBold,
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          CacheManager.loadDataClass() == null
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
                  itemCount: CacheManager.loadDataClass()?.length,
                  itemBuilder: (context, index) {
                    return MenuItem(
                      width: 120,
                      height: 120,
                      iconUrl: 'assets/class.png',
                      iconWidth: 50,
                      title: CacheManager.loadDataClass()?.elementAt(index),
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
