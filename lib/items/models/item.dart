class Item {
  const Item({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
  });

  final int id;
  final String title;
  final String description;
  final ItemStatus status;
}

enum ItemStatus { active, pending, archived }
