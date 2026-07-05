import 'package:fashion_app/models/product_model.dart';
import 'package:fashion_app/screens/prodect_details.dart';
import 'package:fashion_app/widget/category_filteration.dart';
import 'package:fashion_app/widget/cutom_appbar.dart';
import 'package:fashion_app/widget/product_Item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    List<ProductModel> products = [
      ProductModel(
        image: "assets/images/models/model1.png",
        price: "20",
        name: "Top Man Black",
      ),
      ProductModel(
        image: "assets/images/models/model2.png",
        price: "26",
        name: "Deep Grey Essential regul",
      ),
      ProductModel(
        image: "assets/images/models/model3.png",
        price: "50",
        name: "Grey Coat And White T-Shirt",
      ),
      ProductModel(
        image: "assets/images/models/model4.png",
        price: "112",
        name: "Top Man Black with Tors",
      ),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CutomAppbar(
        lead: "assets/svgs/arrow-left.svg",
        title: "Men",
        action: "assets/svgs/cart.svg",
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: CategoryFilteration(),
          ),
          Gap(26),
          Expanded(
            child: GridView.builder(
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 1,
                childAspectRatio: 1 / 1.5,
              ),
              itemBuilder: (context, index) {
                final item = products[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ProductItem(
                    image: item.image,
                    name: item.name,
                    price: item.price,
                    onTap: () => Navigator.push(context,MaterialPageRoute(builder: (c)=>ProdectDetails(image: item.image,name: item.name,price: item.price,))),

                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
