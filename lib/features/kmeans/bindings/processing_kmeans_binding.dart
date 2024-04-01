import 'package:algoritma_knn/features/kmeans/controllers/processing_kmeans_controller.dart';
import 'package:get/instance_manager.dart';

class ProcessingKmeansBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProcessingKmeansController>(
      () => ProcessingKmeansController(),
    );
  }
}
