import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final bool inStock;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.inStock,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.create({
    required String name,
    required String description,
    required double price,
  }) {
    return Product(
      id: const Uuid().v4(),
      name: name,
      description: description,
      price: price,
      inStock: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Product copyWith({
    String? name,
    String? description,
    double? price,
    bool? inStock,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      inStock: inStock ?? this.inStock,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'inStock': inStock,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      inStock: json['inStock'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  @override
  List<Object?> get props =>
      [id, name, description, price, inStock, createdAt, updatedAt];
}
