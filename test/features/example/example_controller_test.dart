import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderException;
import 'package:flutter_starter/features/example/application/example_providers.dart';
import 'package:flutter_starter/features/example/domain/example_item.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/controlled_repository.dart';

void main() {
  late ControlledRepository repository;
  late ProviderContainer container;

  setUp(() {
    repository = ControlledRepository();
    container = ProviderContainer(
      overrides: [exampleRepositoryProvider.overrideWithValue(repository)],
    );
    container.listen(exampleControllerProvider, (_, _) {});
    addTearDown(container.dispose);
  });

  test('loads data from the injected repository and exposes loading', () async {
    expect(container.read(exampleControllerProvider).isLoading, isTrue);
    final result = container.read(exampleControllerProvider.future);
    final item = ExampleItem.fromJson({'id': 'one', 'label': 'Prima'});
    repository.pending.complete([item.copyWith(label: 'One')]);
    expect(item.toJson(), {'id': 'one', 'label': 'Prima'});
    expect((await result).single.label, 'One');
    expect(container.read(exampleControllerProvider).isLoading, isFalse);
  });

  test('recovers from repository failure through reload', () async {
    final failed = expectLater(
      container.read(exampleControllerProvider.future),
      throwsA(
        isA<ProviderException>().having(
          (error) => error.exception,
          'exception',
          isA<StateError>(),
        ),
      ),
    );
    repository.pending.completeError(StateError('private detail'));
    await failed;
    expect(container.read(exampleControllerProvider).hasError, isTrue);
    repository.pending = Completer<List<ExampleItem>>();
    final reload = container.read(exampleControllerProvider.notifier).reload();
    expect(container.read(exampleControllerProvider).isLoading, isTrue);
    repository.pending.complete(const [
      ExampleItem(id: 'ok', label: 'Recovered'),
    ]);
    await reload;
    expect(
      container.read(exampleControllerProvider).requireValue.single.label,
      'Recovered',
    );
  });

  test('ignores a second reload until the active request finishes', () async {
    repository.pending.complete(const []);
    await container.read(exampleControllerProvider.future);
    repository.pending = Completer<List<ExampleItem>>();
    final notifier = container.read(exampleControllerProvider.notifier);
    final reload = notifier.reload();
    await notifier.reload();
    expect(repository.calls, 2);
    repository.pending.complete(const [ExampleItem(id: 'ok', label: 'Latest')]);
    await reload;
    expect(
      container.read(exampleControllerProvider).requireValue.single.label,
      'Latest',
    );
  });

  test('a stale reload cannot overwrite a rebuilt provider', () async {
    repository.pending.complete(const []);
    await container.read(exampleControllerProvider.future);
    final stale = Completer<List<ExampleItem>>();
    repository.pending = stale;
    final reload = container.read(exampleControllerProvider.notifier).reload();
    repository.pending = Completer<List<ExampleItem>>();
    container.invalidate(exampleControllerProvider);
    final replacement = container.read(exampleControllerProvider.future);
    repository.pending.complete(const [ExampleItem(id: 'new', label: 'Fresh')]);
    await replacement;
    stale.complete(const [ExampleItem(id: 'old', label: 'Stale')]);
    await reload;
    expect(
      container.read(exampleControllerProvider).requireValue.single.label,
      'Fresh',
    );
  });
}
