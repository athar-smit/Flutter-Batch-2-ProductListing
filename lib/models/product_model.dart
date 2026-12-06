import 'package:flutter/material.dart';

class ProductModel {
  final String name;
  final String price;
  final Color? borderColor;
  final String image;

  ProductModel({
    required this.name,
    this.borderColor,
    required this.image,
    required this.price,
  });
}


