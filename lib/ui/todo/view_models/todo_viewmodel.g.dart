// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TodoViewModel)
final todoViewModelProvider = TodoViewModelProvider._();

final class TodoViewModelProvider
    extends $AsyncNotifierProvider<TodoViewModel, List<Todo>> {
  TodoViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoViewModelHash();

  @$internal
  @override
  TodoViewModel create() => TodoViewModel();
}

String _$todoViewModelHash() => r'69d659c0814668a39d4ed3f3f485b336b20504f3';

abstract class _$TodoViewModel extends $AsyncNotifier<List<Todo>> {
  FutureOr<List<Todo>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Todo>>, List<Todo>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Todo>>, List<Todo>>,
              AsyncValue<List<Todo>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
