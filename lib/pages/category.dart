import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway/models/product_model.dart';
import 'package:runway/pages/product_details.dart';
import 'package:runway/widgets/custom_appbar.dart';
import '../widgets/category_filter.dart';
import '../widgets/product_item.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<ProductModel> product = [
      ProductModel(
        name: "Top man black",
        price: "20",
        image: "assets/images/models/model 3.png",
      ),
      ProductModel(
        name: "Gray coat and white T-sh..",
        price: "30",
        image: "assets/images/models/model 2.png",
      ),
      ProductModel(
        name: "Gray coat and white T-sh..",
        price: "30",
        image: "assets/images/models/model 1.png",
      ),
      ProductModel(
        name: "Lightweight Men's Puffer Jacket",
        price: "100",
        image: "assets/images/models/model 4.png",
      ),
      ProductModel(
        name: "Top man black with Trous..",
        price: "25",
        image: "assets/images/models/model 5.png",
      ),
    ];

    return Scaffold(
      appBar: CustomAppbar(
          title: "Men",
          prefix: "assets/svgs/arrow-left.svg",
          suffix: "assets/svgs/cart.svg",
      ),
      body: Column(
        children: [
          CategoryFilter(),
          Gap(13),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GridView.builder(
                itemCount: product.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 3,
                  childAspectRatio: 1/1.9,
                ),
                itemBuilder: (context, index) {
                  final item = product[index];
                  return ProductItem(
                    name: item.name,
                    price: item.price,
                    image: item.image,
                    onTap: () => Navigator.push(context,MaterialPageRoute(builder: (context) => ProductDetails(
                      image: item.image,
                      price: item.price,
                      name: item.name,
                    ),)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
