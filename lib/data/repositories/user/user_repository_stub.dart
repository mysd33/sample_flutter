import 'package:logger/logger.dart';
import 'package:sample_flutter/data/repositories/user/user_repository.dart';
import 'package:sample_flutter/domain/models/user/user.dart';

class StubUserRepository implements UserRepository {
  final _logger = Logger();

  @override
  Future<User> authenticate({
    required String userId,
    required String password,
  }) async {
    // TODO: ダミーの遅延処理
    await Future.delayed(const Duration(seconds: 1));
    // TODO: UserRepositoryの呼び出し
    _logger.d("ログイン処理完了: userId $userId, password $password");
    return User(id: userId, name: '山田太郎');
  }
}
