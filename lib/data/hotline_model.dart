class HotlineModel {
  final String name;
  final String number;
  final String description;
  final String category;
  final String image;
  final bool is24Hours;
  final bool isFree;

  HotlineModel({
    required this.name,
    required this.number,
    required this.description,
    required this.category,
    required this.image,
    this.is24Hours = true,
    this.isFree = true,
  });
}
