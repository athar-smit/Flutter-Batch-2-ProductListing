import 'package:flutter/material.dart';
import 'package:flutter_example/constant/app_colors.dart';

class ProductCardWidget extends StatelessWidget {
  final String name;
  final String price;
  final Color? borderColor;
  final String image;
  const new({
    super.key,
    required this.name,
    this.borderColor,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: .circular(30),
        border: Border(
          right: BorderSide(
            color: borderColor ?? AppColors.borderColor,
            width: 5,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withAlpha(30),
            blurRadius: 10,

            spreadRadius: 3,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  name,
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: 50),
              Container(
                decoration: BoxDecoration(
                  borderRadius: .only(
                    topRight: .circular(24),
                    bottomLeft: .circular(24),
                  ),
                  color: AppColors.secondaryColor,
                ),
                padding: .symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  price,
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: 5,
            bottom: 50,
            child: Image.asset(image, height: 200),
          ),
        ],
      ),
    );
  }
}
