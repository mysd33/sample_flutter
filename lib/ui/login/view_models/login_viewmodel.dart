import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_viewmodel.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  final _logger = Logger();

  @override
  FutureOr<void> build() {}

  // TODO: 仮のログイン処理
  Future<void> login({required String userId, required String password}) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      // TODO: ダミーの遅延処理
      await Future.delayed(const Duration(seconds: 1));
      // TODO: UserRepositoryの呼び出し
      _logger.d("ログイン処理完了: userId $userId, password $password");
    });
  }
}
