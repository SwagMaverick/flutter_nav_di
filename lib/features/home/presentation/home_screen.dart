import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_nav_di/app/router.dart';
import 'package:flutter_nav_di/core/di/injection.dart';
import 'package:flutter_nav_di/items/models/item.dart';
import 'package:flutter_nav_di/items/services/item_service.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ItemService _itemService = getIt<ItemService>();

  @override
  Widget build(BuildContext context) {
    final items = <Item>[
      _itemService.getItemById(1)!,
      _itemService.getItemById(2)!,
      _itemService.getItemById(3)!,
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            title: Text(item.title),
            subtitle: Text(item.description),
            onTap: () => context.router.push(DetailRoute(id: item.id)),
          );
        },
      ),
    );
  }
}
