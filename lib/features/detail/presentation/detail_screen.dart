import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_nav_di/core/di/injection.dart';
import 'package:flutter_nav_di/items/extensions/item_status_extension.dart';
import 'package:flutter_nav_di/items/services/item_service.dart';

@RoutePage()
class DetailScreen extends StatelessWidget {
  DetailScreen({super.key, @pathParam required this.id});

  final int id;
  final ItemService _itemService = getIt<ItemService>();

  @override
  Widget build(BuildContext context) {
    final item = _itemService.getItemById(id);

    if (item == null) {
      return const Scaffold(body: Center(child: Text('Item not found')));
    }

    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(item.description),
            const SizedBox(height: 16),
            Chip(
              label: Text(item.status.statusLabel(context)),
              backgroundColor: item.status.statusColor.withValues(alpha: 0.2),
              side: BorderSide(color: item.status.statusColor),
            ),
          ],
        ),
      ),
    );
  }
}
