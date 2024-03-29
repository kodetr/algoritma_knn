import 'package:algoritma_knn/features/knn/controllers/euclidean_nilaik_controller.dart';
import 'package:get/instance_manager.dart';

class EuclideanNilaiKBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EuclideanNilaiKController>(
      () => EuclideanNilaiKController(),
    );
  }
}
