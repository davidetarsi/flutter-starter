import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/in_memory_example_repository.dart';
import '../domain/example_item.dart';
import '../domain/example_repository.dart';

part 'example_providers.g.dart';

@Riverpod(keepAlive: true)
ExampleRepository exampleRepository(Ref ref) => InMemoryExampleRepository();

// Keep recovery explicit through the Reload action.
Duration? _noRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noRetry)
class ExampleController extends _$ExampleController {
  Object? _generation;

  @override
  Future<List<ExampleItem>> build() {
    _generation = Object();
    ref.onDispose(() => _generation = null);
    return ref.watch(exampleRepositoryProvider).loadItems();
  }

  Future<void> reload() async {
    if (state.isLoading) return;
    final generation = _generation;
    final repository = ref.read(exampleRepositoryProvider);
    state = const AsyncLoading();
    final next = await AsyncValue.guard(repository.loadItems);
    // A page may have disappeared while the repository was pending.
    if (generation == _generation && _generation != null) state = next;
  }
}
