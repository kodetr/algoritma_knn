import 'package:algoritma_knn/features/kmeans/controllers/centroid_controller.dart';
import 'package:get/instance_manager.dart';

class CentroidBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CentroidController>(
      () => CentroidController(),
    );
  }
}
