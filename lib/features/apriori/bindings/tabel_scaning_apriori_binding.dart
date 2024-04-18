import 'package:algoritma_knn/features/apriori/controllers/tabel_scaning_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class TabelScaningAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TabelScaningAprioriController>(
      () => TabelScaningAprioriController(),
    );
  }
}
