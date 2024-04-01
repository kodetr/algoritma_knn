import 'package:algoritma_knn/features/kmeans/controllers/processing_kmeans_controller.dart';
import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class ProcessingKmeansPage extends GetView<ProcessingKmeansController> {
  ProcessingKmeansPage({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PROCESSING',
        ),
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
              'Euclidean Distance',
              style:
                  blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 15),
            ),
            RichText(
              textAlign: TextAlign.justify,
              text: TextSpan(
                text:
                    'Euclidean sebagai metrik untuk menghitung jarak atau kesamaan antara titik-titik data dan centroid dalam algoritma K-Means',
                style: TextStyle(fontSize: 14.0, color: greyColor),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomFillButton(
              title: 'Distance',
              color: purpleColor,
              onPressed: () async {
                // Navigator.pushNamed(context, Routes.KMEANSEUCLIDEAN);
              },
            ),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
}
