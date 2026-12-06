//Main File
import 'package:flutter/material.dart';
import 'package:flutter_example/constant/app_colors.dart';
import 'package:flutter_example/models/product_model.dart';
import 'package:flutter_example/product_list.dart';
import 'package:flutter_example/widget/product_card_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          alignment: .bottomCenter,
          children: [
            Container(
              height: size.height * 0.75, //60%
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: .only(
                  topLeft: .circular(40),
                  topRight: .circular(40),
                ),
              ),
            ),

            Padding(
              padding: .only(top: 100, left: 20, right: 20),
              child: ListView.separated(
                itemCount: ProductList.productList.length,
                separatorBuilder: (context, index) => SizedBox(height: 50),
                itemBuilder: (context, index) {
                  final ProductModel product = ProductList.productList[index];
                  return ProductCardWidget(
                    name: product.name,
                    image: product.image,
                    price: product.price,
                    borderColor: product.borderColor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
