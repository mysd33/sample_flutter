import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sample_flutter/data/repositories/user/user_repository.dart';
import 'package:sample_flutter/data/repositories/user/user_repository_api.dart';
import 'package:sample_flutter/data/services/local/local_data_service.dart';

// DIの定義
part 'dependencies.g.dart';

/// UserRepository
@Riverpod(keepAlive: true)
UserRepository userRepository(Ref ref) {
  // TODO: Service(ApiClient)の実装をDI
  return ApiUserRepository();
}

@Riverpod(keepAlive: true)
LocalDataService localDataService(Ref ref) {
  return LocalDataService();
}
