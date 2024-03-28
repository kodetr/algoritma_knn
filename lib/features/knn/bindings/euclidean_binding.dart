import 'package:algoritma_knn/features/knn/controllers/euclidean_controller.dart';
import 'package:get/instance_manager.dart';

class EuclideanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EuclideanController>(
      () => EuclideanController(),
    );
  }
}
