import 'package:flutter_example/constant/app_colors.dart';
import 'package:flutter_example/models/product_model.dart';

class ProductList {
  static List productList = [
    ProductModel(
      name: "Classic Leather \nArm Chair",
      image: "assets/images/chair_1.png",
      price: "\$200",
      borderColor: AppColors.borderColor,
    ),
    ProductModel(
      name: "Poppy Plastic \ntube Chair",
      image: "assets/images/chair_2.png",
      price: "\$165",
      borderColor: AppColors.secondaryColor,
    ),
    ProductModel(
      name: "Bar Stool \nChair",
      image: "assets/images/chair_3.png",
      price: "\$165",
      borderColor: AppColors.borderColor,
    ),
  ];
}
