import 'example_item.dart';

abstract interface class ExampleRepository {
  Future<List<ExampleItem>> loadItems();
}
