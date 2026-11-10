import 'dart:async';

import 'package:flutter_starter/features/example/domain/example_item.dart';
import 'package:flutter_starter/features/example/domain/example_repository.dart';

class ControlledRepository implements ExampleRepository {
  Completer<List<ExampleItem>> pending = Completer<List<ExampleItem>>();
  int calls = 0;

  @override
  Future<List<ExampleItem>> loadItems() {
    calls++;
    return pending.future;
  }
}
