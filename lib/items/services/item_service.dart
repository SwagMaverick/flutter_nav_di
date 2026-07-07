import 'package:injectable/injectable.dart';
import 'package:flutter_nav_di/items/models/item.dart';
import 'package:flutter_nav_di/items/repositories/item_repository.dart';

@injectable
class ItemService {
  ItemService(this._repository);

  final ItemRepository _repository;

  Item? getItemById(int id) {
    return _repository.getItemById(id);
  }
}
