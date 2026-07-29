class Book {
  const Book({
    required this.id,
    required this.name,
    required this.publisher,
    required this.defaultSellingPrice,
    required this.openingStock,
    required this.isActive,
  });

  final String id;
  final String name;
  final String publisher;
  final double defaultSellingPrice;
  final int openingStock;
  final bool isActive;
}
