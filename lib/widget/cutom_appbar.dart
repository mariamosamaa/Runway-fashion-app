import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: must_be_immutable
class CutomAppbar extends StatelessWidget implements PreferredSizeWidget {
   CutomAppbar({
    super.key,
    required this.lead,
    required this.title,
    required this.action,
    this.ontap,
  });
  final String lead;
  final String title;
  final String action;
  Function()? ontap;
  @override
  Size get preferredSize => Size.fromHeight(70);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0.0,
      backgroundColor: Colors.white,
      toolbarHeight: preferredSize.height,
      leading: SizedBox.shrink(),
      leadingWidth: 0.0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: ontap,
            child: SvgPicture.asset(lead, width: 25)),
          Text(
            title,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SvgPicture.asset(action, width: 20),
        ],
      ),
    );
  }
}
