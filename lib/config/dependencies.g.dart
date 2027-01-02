// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependencies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// UserRepository

@ProviderFor(userRepository)
final userRepositoryProvider = UserRepositoryProvider._();

/// UserRepository

final class UserRepositoryProvider
    extends $FunctionalProvider<UserRepository, UserRepository, UserRepository>
    with $Provider<UserRepository> {
  /// UserRepository
  UserRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userRepositoryHash();

  @$internal
  @override
  $ProviderElement<UserRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserRepository create(Ref ref) {
    return userRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRepository>(value),
    );
  }
}

String _$userRepositoryHash() => r'004de2c4bc2d466e8d1560a01444f1f0f4948fb4';

/// TodoRepository

@ProviderFor(todoRepository)
final todoRepositoryProvider = TodoRepositoryProvider._();

/// TodoRepository

final class TodoRepositoryProvider
    extends $FunctionalProvider<TodoRepository, TodoRepository, TodoRepository>
    with $Provider<TodoRepository> {
  /// TodoRepository
  TodoRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todoRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todoRepositoryHash();

  @$internal
  @override
  $ProviderElement<TodoRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TodoRepository create(Ref ref) {
    return todoRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodoRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodoRepository>(value),
    );
  }
}

String _$todoRepositoryHash() => r'107eccf7e6c1dc47e5a9b39af23cc23356f52db2';

@ProviderFor(localDataService)
final localDataServiceProvider = LocalDataServiceProvider._();

final class LocalDataServiceProvider
    extends
        $FunctionalProvider<
          LocalDataService,
          LocalDataService,
          LocalDataService
        >
    with $Provider<LocalDataService> {
  LocalDataServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localDataServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localDataServiceHash();

  @$internal
  @override
  $ProviderElement<LocalDataService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocalDataService create(Ref ref) {
    return localDataService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalDataService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalDataService>(value),
    );
  }
}

String _$localDataServiceHash() => r'40e8d153cb35855585d12eb500760306f0995882';
