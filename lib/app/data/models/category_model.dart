class Category {
  final String id;
  final String name;
  final String displayName;
  final int iconCode;
  final String query;

  Category({
    required this.id,
    required this.name,
    required this.displayName,
    required this.iconCode,
    required this.query,
  });

  // Helper untuk mendapatkan nama tanpa line break
  String get singleLineName => displayName.replaceAll('\n', ' ');
}
