import 'package:sample_flutter/domain/models/user/user.dart';

abstract class UserRepository {
  // TODO: 仮のAPI
  /// 認証処理
  Future<User?> authenticate({
    required String userId,
    required String password,
  });
}
