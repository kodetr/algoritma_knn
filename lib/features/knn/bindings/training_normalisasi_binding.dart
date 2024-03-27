import 'package:algoritma_knn/features/knn/controllers/training_normalisasi_controller.dart';
import 'package:get/instance_manager.dart';

class TrainingNorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingNorController>(
      () => TrainingNorController(),
    );
  }
}
