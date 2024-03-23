import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/until/cache_manager.dart';
import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';

class TitleInputPage extends StatefulWidget {
  const TitleInputPage({super.key});

  @override
  State<TitleInputPage> createState() => _TitleInputPageState();
}

class _TitleInputPageState extends State<TitleInputPage> {
  final judulController = TextEditingController(text: '');
  final descController = TextEditingController(text: '');

  @override
  void initState() {
    judulController.text = CacheManager.loadDataTitle() ?? '';
    descController.text = CacheManager.loadDataDesc() ?? '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KETERANGAN'),
      ),
      body: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: whiteColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomFormField(
              title: 'Judul',
              controller: judulController,
              onChanged: (value) {
                if (value != null) {
                  CacheManager.saveDataTitle(value);
                }
              },
            ),
            const SizedBox(
              height: 16,
            ),
            CustomFormField(
              title: 'Deskripsi',
              controller: descController,
              onChanged: (value) {
                if (value != null) {
                  CacheManager.saveDataDesc(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
