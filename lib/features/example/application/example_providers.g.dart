// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'example_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$exampleRepositoryHash() => r'00fc58e4169220bb9d27acae0bcc69b5f0b1b408';

/// See also [exampleRepository].
@ProviderFor(exampleRepository)
final exampleRepositoryProvider =
    AutoDisposeProvider<ExampleRepository>.internal(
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
typedef ExampleRepositoryRef = AutoDisposeProviderRef<ExampleRepository>;
String _$exampleControllerHash() => r'12ce8ea1cc4daa576451312661fd2d43ee631d2b';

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
