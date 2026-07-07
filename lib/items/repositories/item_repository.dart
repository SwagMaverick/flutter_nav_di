import 'package:injectable/injectable.dart';
import 'package:flutter_nav_di/items/models/item.dart';

@lazySingleton
class ItemRepository {
  Item? getItemById(int id) {
    final items = <Item>[
      const Item(
        id: 1,
        title: 'First Item',
        description: 'A sample item with an active status.',
        status: ItemStatus.active,
      ),
      const Item(
        id: 2,
        title: 'Second Item',
        description: 'This item is pending review.',
        status: ItemStatus.pending,
      ),
      const Item(
        id: 3,
        title: 'Third Item',
        description: 'This item was archived recently.',
        status: ItemStatus.archived,
      ),
    ];
    return items.where((item) => item.id == id).firstOrNull;
  }
}

extension on Iterable<Item> {
  Item? get firstOrNull => isEmpty ? null : first;
}
