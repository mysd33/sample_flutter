import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository_api.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository_stub.dart';
import 'package:sample_flutter/data/repositories/user/user_repository.dart';
import 'package:sample_flutter/data/repositories/user/user_repository_api.dart';
import 'package:sample_flutter/data/repositories/user/user_repository_stub.dart';
import 'package:sample_flutter/data/services/local/local_data_service.dart';

// DIの定義
part 'dependencies.g.dart';

/// UserRepository
@Riverpod(keepAlive: true)
UserRepository userRepository(Ref ref) {
  // TODO: Service(ApiClient)の実装をDI
  return ApiUserRepository();
}

/// TodoRepository
@Riverpod(keepAlive: true)
TodoRepository todoRepository(Ref ref) {
  // TODO: Service(ApiClient)の実装をDI
  return ApiTodoRepository();
}

@Riverpod(keepAlive: true)
LocalDataService localDataService(Ref ref) {
  return LocalDataService();
}

List<Override> overridesForDevelopment() {
  // TODO: 開発時のみスタブに差し替えするように定義を切り出す
  return [
    userRepositoryProvider.overrideWith(
      (ref) => StubUserRepository(ref.watch(localDataServiceProvider)),
    ),
    todoRepositoryProvider.overrideWith(
      (ref) => StubTodoRepository(ref.watch(localDataServiceProvider)),
    ),
  ];
}
