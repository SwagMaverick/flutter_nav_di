import 'package:flutter/material.dart';
import 'package:flutter_nav_di/items/models/item.dart';

extension ItemStatusExtension on ItemStatus {
  String statusLabel(BuildContext context) {
    switch (this) {
      case ItemStatus.active:
        return 'Active';
      case ItemStatus.pending:
        return 'Pending';
      case ItemStatus.archived:
        return 'Archived';
    }
  }

  Color get statusColor {
    switch (this) {
      case ItemStatus.active:
        return Colors.green;
      case ItemStatus.pending:
        return Colors.amber;
      case ItemStatus.archived:
        return Colors.grey;
    }
  }
}
