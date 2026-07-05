import 'package:fashion_app/widget/category_filteration.dart';
import 'package:fashion_app/widget/cutom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class ProdectDetails extends StatefulWidget {
  const ProdectDetails({super.key, this.image, this.name, this.price});

  final String? image, name, price;

  @override
  State<ProdectDetails> createState() => _ProdectDetailsState();
}

class _ProdectDetailsState extends State<ProdectDetails> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBottomSheet();
    });
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      barrierColor: Colors.transparent,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.22,
          minChildSize: 0.22,
          maxChildSize: 0.7,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                children: [
                  // Drag Handle
                  Center(
                    child: Container(
                      width: 80,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const Gap(20),

                  // Product Name
                  Text(
                    widget.name ?? "",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const Gap(12),

                  // Price + Favorite
                  Row(
                    children: [
                      Text(
                        "\$ ${widget.price ?? ''}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      const Icon(Icons.favorite_border),

                      const Gap(5),

                      const Text(
                        "450",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    
                  ),
                  Gap(10),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        width: 0.5,color: Colors.black12
                      )
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                             Text("Select color", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),),
                             Gap(10),
                             SvgPicture.asset("assets/svgs/select.svg"),
                          ],
                        ),
                        Container(height: 10,width: 3,color: Colors.black12,),

                        Row(
                          children: [
                             Text("Select size", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),),
                             Gap(10),
                             SvgPicture.asset("assets/svgs/select.svg"),
                          ],
                        ),
                      ],
                    ),
                    
                  ),
                  Gap(20),
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: Colors.black
          ),
          child: Center(
              child: Text("Add To Bag",
                  style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16),
              ),
          ),
        ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: CutomAppbar(
        lead: "assets/svgs/arrow-left.svg",
        title: "Men",
        action: "assets/svgs/cart.svg",
        ontap: () => Navigator.pop(context),
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: CategoryFilteration(),
          ),

          const Gap(26),

          Container(
            width: 200,
            height: 410,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Stack(
                children: [
                  Center(
                    child: Image.asset(widget.image ?? "", fit: BoxFit.contain),
                  ),

                  Positioned(
                    right: 10,
                    left: 30,
                    top: 365,
                    child: Image.asset("assets/images/shadow.png", width: 1100),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
