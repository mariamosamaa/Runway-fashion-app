import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

// ignore: must_be_immutable
class ProductItem extends StatelessWidget {
  ProductItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.onTap,
  });
  String name, price, image;
  Function ()? onTap;
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onTap,
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 200,
              height: 190,
              decoration: BoxDecoration(
                color: Color(0xffECECEC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    Center(child: Image.asset(image)),
                    Positioned(
                      right: 10,
                      left: 10,
                      top: 154,
                      child: Image.asset("assets/images/shadow.png"),
                    ),
                  ],
                ),
              ),
            ),
            Gap(10),
            Text(
              name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Gap(5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  "\$ $price",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Icon(Icons.favorite_border),
              ],
            ),
          ],
        ),
    )
    ;
   
  }
}
