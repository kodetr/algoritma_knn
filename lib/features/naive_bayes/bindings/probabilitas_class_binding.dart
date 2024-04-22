import 'package:algoritma_knn/features/naive_bayes/controllers/probabilitas_class_controller.dart';
import 'package:get/instance_manager.dart';

class ProbabilitasClassBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProbabilitasClassController>(
      () => ProbabilitasClassController(),
    );
  }
}
