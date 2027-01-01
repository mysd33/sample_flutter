/// ユーザのドメインオブジェクトクラス
class User {
  const User({
    required this.id,
    required this.name,
    this.isAdmin = false,
    this.password,
  });
  final String id;
  final String name;
  final bool isAdmin;
  final String? password;
}
