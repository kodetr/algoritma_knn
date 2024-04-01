import 'package:algoritma_knn/features/kmeans/controllers/data_controller.dart';
import 'package:get/instance_manager.dart';

class DataKmeansBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataKmeansController>(
      () => DataKmeansController(),
    );
  }
}
