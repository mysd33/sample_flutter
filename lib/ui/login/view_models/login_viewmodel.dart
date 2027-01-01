import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sample_flutter/config/dependencies.dart';
import 'package:sample_flutter/data/repositories/user/user_repository.dart';

part 'login_viewmodel.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  late UserRepository _userRepository;
  @override
  FutureOr<void> build() {
    _userRepository = ref.watch(userRepositoryProvider);
  }

  Future<void> login({required String userId, required String password}) async {
    state = const AsyncLoading();
    // TODO: 仮のログイン処理
    state = await AsyncValue.guard(() async {
      await _userRepository.authenticate(userId: userId, password: password);
    });
  }
}
