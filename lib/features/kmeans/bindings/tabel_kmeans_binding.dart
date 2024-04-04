import 'package:algoritma_knn/features/kmeans/controllers/tabel_kmeans_controller.dart';
import 'package:get/instance_manager.dart';

class TabelKmeansBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TabelKmeansController>(
      () => TabelKmeansController(),
    );
  }
}
