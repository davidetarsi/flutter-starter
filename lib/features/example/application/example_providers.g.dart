// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'example_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$exampleRepositoryHash() => r'98575691586a120dfcd737182c9387b6287af8be';

/// See also [exampleRepository].
@ProviderFor(exampleRepository)
final exampleRepositoryProvider = Provider<ExampleRepository>.internal(
  exampleRepository,
  name: r'exampleRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$exampleRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExampleRepositoryRef = ProviderRef<ExampleRepository>;
String _$exampleControllerHash() => r'3b7cf95a5d1a45c8aedca09c69ecfcd8fd18d840';

/// See also [ExampleController].
@ProviderFor(ExampleController)
final exampleControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      ExampleController,
      List<ExampleItem>
    >.internal(
      ExampleController.new,
      name: r'exampleControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$exampleControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ExampleController = AutoDisposeAsyncNotifier<List<ExampleItem>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
