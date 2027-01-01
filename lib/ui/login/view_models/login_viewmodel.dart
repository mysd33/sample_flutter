import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sample_flutter/config/dependencies.dart';
import 'package:sample_flutter/data/repositories/user/user_repository.dart';
import 'package:sample_flutter/domain/models/user/user.dart';

part 'login_viewmodel.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  late UserRepository _userRepository;
  @override
  FutureOr<User?> build() {
    _userRepository = ref.watch(userRepositoryProvider);
    return null;
  }

  Future<void> login({required String userId, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _userRepository.authenticate(
        userId: userId,
        password: password,
      );
    });
  }
}
