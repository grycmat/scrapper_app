class Item {
  String id;
  String name;
  String? image;
  String url;
  String date;
  String minPrice;
  String maxPrice;
  String price;
  String quantity;

  Item({
    required this.name,
    this.image,
    required this.url,
    required this.date,
    required this.maxPrice,
    required this.minPrice,
    required this.price,
    required this.quantity,
  }): id = url;
}
