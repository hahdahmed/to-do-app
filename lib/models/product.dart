// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProductdataClass {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  double rate;
  int count;

  ProductdataClass({
    required this.id,
    required this.price,
    required this.title,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
    required this.count,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': {'rate': rate, 'count': count},
    };
  }

  factory ProductdataClass.fromMap(Map<String, dynamic> map) {
    return ProductdataClass(
      id: map['id'] as int,
      title: map['title'] as String,
      price: (map['price'] as num).toDouble(),

      description: map['description'] as String,
      category: map['category'] as String,
      image: map['image'] as String,
      rate: (map['rating']['rate'] as num).toDouble(),
      count: map['rating']['count'],
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductdataClass.fromJson(String source) =>
      ProductdataClass.fromMap(json.decode(source) as Map<String, dynamic>);
}
