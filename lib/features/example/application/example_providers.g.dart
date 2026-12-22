// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'example_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(exampleRepository)
const exampleRepositoryProvider = ExampleRepositoryProvider._();

final class ExampleRepositoryProvider
    extends
        $FunctionalProvider<
          ExampleRepository,
          ExampleRepository,
          ExampleRepository
        >
    with $Provider<ExampleRepository> {
  const ExampleRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exampleRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exampleRepositoryHash();

  @$internal
  @override
  $ProviderElement<ExampleRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExampleRepository create(Ref ref) {
    return exampleRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExampleRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExampleRepository>(value),
    );
  }
}

String _$exampleRepositoryHash() => r'98575691586a120dfcd737182c9387b6287af8be';

@ProviderFor(ExampleController)
const exampleControllerProvider = ExampleControllerProvider._();

final class ExampleControllerProvider
    extends $AsyncNotifierProvider<ExampleController, List<ExampleItem>> {
  const ExampleControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'exampleControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exampleControllerHash();

  @$internal
  @override
  ExampleController create() => ExampleController();
}

String _$exampleControllerHash() => r'59eb99dfd8fedeb82c6047c78a651f77de43b840';

abstract class _$ExampleController extends $AsyncNotifier<List<ExampleItem>> {
  FutureOr<List<ExampleItem>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<ExampleItem>>, List<ExampleItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ExampleItem>>, List<ExampleItem>>,
              AsyncValue<List<ExampleItem>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
