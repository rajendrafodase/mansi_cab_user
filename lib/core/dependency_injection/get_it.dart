
import 'package:mansi_cab_user/gt_export.dart';

final getItInstance = GetIt.instance;

void setupLocator() {
  getItInstance.registerLazySingleton(() => DioHandler());

}

/// Reset GetIt completely (removes all instances)
Future<void> reSetupLocator() async {
  await getItInstance.reset();
  setupLocator(); // re-register after reset
}
