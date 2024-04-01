import 'package:algoritma_knn/features/kmeans/controllers/sentroid_controller.dart';
import 'package:get/instance_manager.dart';

class SentroidBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SentroidController>(
      () => SentroidController(),
    );
  }
}
