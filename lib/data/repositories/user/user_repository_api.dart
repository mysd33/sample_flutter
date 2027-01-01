import 'package:sample_flutter/data/repositories/user/user_repository.dart';
import 'package:sample_flutter/domain/models/user/user.dart';

class ApiUserRepository implements UserRepository {
  @override
  Future<User> authenticate({
    required String userId,
    required String password,
  }) async {
    // 未実装
    throw UnimplementedError(
      'UserRepositoryStub.authenticate is not implemented yet.',
    );
  }
}
