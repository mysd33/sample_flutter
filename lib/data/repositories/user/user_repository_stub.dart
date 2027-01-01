import 'package:logger/logger.dart';
import 'package:sample_flutter/data/repositories/user/user_repository.dart';
import 'package:sample_flutter/data/services/local/local_data_service.dart';
import 'package:sample_flutter/domain/models/user/user.dart';

class StubUserRepository implements UserRepository {
  StubUserRepository(this._localDataService);

  final LocalDataService _localDataService;

  final _logger = Logger();

  @override
  Future<User?> authenticate({
    required String userId,
    required String password,
  }) async {
    _logger.d("ログイン処理: userId $userId, password $password");
    final user = await _localDataService.findOne(userId);
    if (user == null) {
      return null;
    }
    // TODO: パスワード誤りの場合、認証エラーをスローするように修正
    if (user.password != password) {
      return null;
    }
    return user;
  }
}
