import '../domain/example_item.dart';
import '../domain/example_repository.dart';

/// Replace this adapter; it deliberately has no network or persistence.
class InMemoryExampleRepository implements ExampleRepository {
  @override
  Future<List<ExampleItem>> loadItems() async => const [
    ExampleItem(id: 'flutter', label: 'Flutter'),
    ExampleItem(id: 'riverpod', label: 'Riverpod'),
    ExampleItem(id: 'material', label: 'Material 3'),
  ];
}
