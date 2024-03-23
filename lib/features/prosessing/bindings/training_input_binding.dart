import 'package:algoritma_knn/features/prosessing/controllers/training_input_controller.dart';
import 'package:get/instance_manager.dart';

class TrainingInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingInputController>(
      () => TrainingInputController(),
    );
  }
}
