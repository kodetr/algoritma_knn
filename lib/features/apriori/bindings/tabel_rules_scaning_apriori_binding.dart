import 'package:algoritma_knn/features/apriori/controllers/tabel_rules_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class TabelRulesAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TabelRulesAprioriController>(
      () => TabelRulesAprioriController(),
    );
  }
}
