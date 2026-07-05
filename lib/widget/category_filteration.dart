import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class CategoryFilteration extends StatelessWidget {
  const CategoryFilteration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: Colors.black12)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            Text(
              "Sort by",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Gap(10),
            SvgPicture.asset("assets/svgs/select.svg"),
            Spacer(),
            SvgPicture.asset("assets/svgs/filter.svg"),
            Gap(10),
            Text(
              "Filter",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Gap(20),
            SvgPicture.asset("assets/svgs/grid.svg"),
            Gap(20),
            SvgPicture.asset("assets/svgs/groups.svg"),
          ],
        ),
      ),
    );
  }
}
