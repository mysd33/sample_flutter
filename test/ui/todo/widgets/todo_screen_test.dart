import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sample_flutter/config/dependencies.dart';
import 'package:sample_flutter/data/repositories/todo/todo_repository_stub.dart';
import 'package:sample_flutter/data/services/local/local_data_service.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';
import 'package:sample_flutter/routing/router.dart';
import 'package:sample_flutter/routing/routes.dart';
import 'package:sample_flutter/ui/core/l10n/app_localizations.dart';
import 'package:sample_flutter/ui/todo/widgets/todo_screen.dart';

class _FailingTodoRepository extends StubTodoRepository {
  _FailingTodoRepository() : super(LocalDataService());

  bool failLoading = false;
  bool failCreating = false;
  bool failUpdating = false;
  bool failDeleting = false;

  @override
  Future<List<Todo>> findAll() {
    if (failLoading) return Future.error(StateError('load failed'));
    return super.findAll();
  }

  @override
  Future<void> create(Todo todo) {
    if (failCreating) return Future.error(StateError('create failed'));
    return super.create(todo);
  }

  @override
  Future<void> update(Todo todo) {
    if (failUpdating) return Future.error(StateError('update failed'));
    return super.update(todo);
  }

  @override
  Future<void> delete(String id) {
    if (failDeleting) return Future.error(StateError('delete failed'));
    return super.delete(id);
  }
}

class _DelayedRefreshRepository extends StubTodoRepository {
  _DelayedRefreshRepository(super.service);

  bool delayRefresh = false;
  final List<Completer<List<Todo>>> pending = [];
  final List<List<Todo>> snapshots = [];

  @override
  Future<List<Todo>> findAll() async {
    final todos = await super.findAll();
    if (!delayRefresh) return todos;
    snapshots.add(todos);
    final completer = Completer<List<Todo>>();
    pending.add(completer);
    return completer.future;
  }
}

Widget _app(StubTodoRepository repository) {
  final overrides = [todoRepositoryProvider.overrideWith((ref) => repository)];
  return ProviderScope(
    overrides: overrides,
    child: const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: TodoScreen(),
    ),
  );
}

void main() {
  testWidgets('validates input and adds todos to the list', (tester) async {
    final service = LocalDataService();
    await tester.pumpWidget(_app(StubTodoRepository(service)));
    await tester.pumpAndSettle();

    expect(find.text('Todoリスト'), findsOneWidget);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '   ');
    await tester.tap(find.text('作成'));
    await tester.pumpAndSettle();
    expect(find.text('やることは必須です。'), findsOneWidget);
    expect(await service.getTodos(), isEmpty);

    await tester.enterText(find.byType(TextFormField), '  買い物  ');
    await tester.tap(find.text('作成'));
    await tester.pumpAndSettle();
    expect(find.text('買い物'), findsOneWidget);
    expect((await service.getTodos()).single.title, '買い物');

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '掃除');
    await tester.tap(find.text('作成'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.text('買い物'), findsOneWidget);
    expect(find.text('掃除'), findsOneWidget);
  });

  testWidgets('reports creation errors and allows retry', (tester) async {
    final repository = _FailingTodoRepository()..failCreating = true;
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '買い物');
    await tester.tap(find.text('作成'));
    await tester.pumpAndSettle();
    expect(find.text('Todoを作成できませんでした。'), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);

    repository.failCreating = false;
    await tester.tap(find.text('作成'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('買い物'), findsOneWidget);
  });

  testWidgets('completes and deletes the selected todo', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final service = LocalDataService();
    final createdAt = DateTime(2027);
    final todo = Todo('1', '買い物', createdAt);
    await service.createTodo(todo);
    await service.createTodo(Todo('2', '掃除', createdAt));
    await tester.pumpWidget(_app(StubTodoRepository(service)));
    await tester.pumpAndSettle();

    expect(tester.widget<Text>(find.text('買い物')).style?.decoration, isNull);
    await tester.tap(find.text('完了').first);
    await tester.pumpAndSettle();
    final updated = await service.findTodo(todo.id);
    expect(updated?.finished, isTrue);
    expect(updated?.title, todo.title);
    expect(updated?.createAt, createdAt);
    expect(
      tester.widget<Text>(find.text('買い物')).style?.decoration,
      TextDecoration.lineThrough,
    );
    expect(
      tester
          .widget<ElevatedButton>(
            find.widgetWithText(ElevatedButton, '完了').first,
          )
          .onPressed,
      isNull,
    );

    await tester.tap(find.text('削除').first);
    await tester.pumpAndSettle();
    expect(await service.findTodo(todo.id), isNull);
    expect((await service.getTodos()).single.id, '2');
    expect(find.text('買い物'), findsNothing);
    expect(find.text('掃除'), findsOneWidget);
  });

  testWidgets(
    'reports complete and delete failures without changing the todo',
    (tester) async {
      final repository = _FailingTodoRepository();
      await repository.create(Todo('1', '買い物', DateTime(2027)));
      repository.failUpdating = true;
      repository.failDeleting = true;
      await tester.pumpWidget(_app(repository));
      await tester.pumpAndSettle();

      await tester.tap(find.text('完了'));
      await tester.pumpAndSettle();
      expect(find.text('Todoを完了できませんでした。'), findsOneWidget);
      expect((await repository.findOne('1'))?.finished, isFalse);

      await tester.tap(find.text('削除'));
      await tester.pumpAndSettle();
      expect(find.text('Todoを削除できませんでした。'), findsOneWidget);
      expect(await repository.findOne('1'), isNotNull);
    },
  );

  testWidgets('keeps the newest list when refreshes finish out of order', (
    tester,
  ) async {
    final service = LocalDataService();
    await service.createTodo(Todo('1', '買い物', DateTime(2027)));
    await service.createTodo(Todo('2', '掃除', DateTime(2027)));
    final repository = _DelayedRefreshRepository(service);
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();
    repository.delayRefresh = true;

    await tester.tap(find.text('完了').first);
    await tester.pump();
    await tester.tap(find.text('完了').last);
    await tester.pump();
    expect(repository.pending, hasLength(2));

    repository.pending[1].complete(repository.snapshots[1]);
    await tester.pumpAndSettle();
    repository.pending[0].complete(repository.snapshots[0]);
    await tester.pumpAndSettle();
    expect(
      tester.widget<Text>(find.text('買い物')).style?.decoration,
      TextDecoration.lineThrough,
    );
    expect(
      tester.widget<Text>(find.text('掃除')).style?.decoration,
      TextDecoration.lineThrough,
    );
  });

  testWidgets('reports list errors and allows retry', (tester) async {
    final repository = _FailingTodoRepository()..failLoading = true;
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();

    expect(find.text('Todoリストを読み込めませんでした。'), findsOneWidget);
    repository.failLoading = false;
    await tester.tap(find.text('再試行'));
    await tester.pumpAndSettle();
    expect(find.text('Todoリストを読み込めませんでした。'), findsNothing);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  testWidgets('shows a list error if refresh fails after creation', (
    tester,
  ) async {
    final repository = _FailingTodoRepository();
    await tester.pumpWidget(_app(repository));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '買い物');
    repository.failLoading = true;
    await tester.tap(find.text('作成'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Todoリストを読み込めませんでした。'), findsOneWidget);

    repository.failLoading = false;
    await tester.tap(find.text('再試行'));
    await tester.pumpAndSettle();
    expect(find.text('買い物'), findsOneWidget);
  });

  testWidgets('opens the todo screen from the menu at /todo', (tester) async {
    final appRouter = router();
    addTearDown(appRouter.dispose);
    appRouter.go(Routes.menu);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          todoRepositoryProvider.overrideWith(
            (ref) => StubTodoRepository(LocalDataService()),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: appRouter,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Todoリスト'));
    await tester.pumpAndSettle();
    expect(
      appRouter.routerDelegate.currentConfiguration.last.matchedLocation,
      '/todo',
    );
    expect(find.byType(TodoScreen), findsOneWidget);
  });
}
