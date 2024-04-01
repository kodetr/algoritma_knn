import 'package:algoritma_knn/features/kmeans/controllers/euclidean_kmeans_controller.dart';
import 'package:get/instance_manager.dart';

class EuclideanKmeansBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EuclideanKmeansController>(
      () => EuclideanKmeansController(),
    );
  }
}
