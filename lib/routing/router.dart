import 'package:go_router/go_router.dart';
import 'package:sample_flutter/routing/routes.dart';
import 'package:sample_flutter/ui/login/view_models/login_viewmodel.dart';
import 'package:sample_flutter/ui/login/widgets/login_screen.dart';
import 'package:sample_flutter/ui/login/widgets/menu_screen.dart';
import 'package:sample_flutter/ui/todo/widgets/todo_screen.dart';

/// go_routerの画面遷移定義
GoRouter router() => GoRouter(
  initialLocation: Routes.home,
  // TODO: 未ログイン時のredirectの実装
  routes: [
    // トップ画面（ログイン画面）
    GoRoute(
      path: Routes.home,
      builder: (context, state) {
        return LoginScreen(viewModel: LoginViewModel());
      },
    ),
    // メニュー画面
    GoRoute(
      path: Routes.menu,
      builder: (context, state) {
        return MenuScreen();
      },
    ),
    GoRoute(path: Routes.todo, builder: (context, state) => const TodoScreen()),
  ],
);
