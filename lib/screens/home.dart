import 'package:fashion_app/models/category_model.dart';
import 'package:fashion_app/screens/categories.dart';
import 'package:fashion_app/widget/cutom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:video_player/video_player.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset("assets/video/ved.mp4")
      ..initialize().then((_) {
        _controller
          ..setLooping(true)
          ..play();

        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<CategoryModel> cate = [
    CategoryModel(image: "assets/images/category/Women.png", name: "Women"),
    CategoryModel(image: "assets/images/category/Men.png", name: "Men"),
    CategoryModel(image: "assets/images/category/Kids.png", name: "Kids"),
    CategoryModel(image: "assets/images/category/Health.png", name: "Health"),
    CategoryModel(image: "assets/images/category/Deals.png", name: "Deals"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CutomAppbar(
        lead: "assets/svgs/menu.svg",
        title: "Runway",
        action: "assets/svgs/notification.svg",
      ),
      body: _controller.value.isInitialized
          ? SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Video
                  AspectRatio(
                    aspectRatio: 0.8,
                    child: VideoPlayer(_controller),
                  ),
                  Gap(1),
                  // Content below video
                  Container(
                    width: double.infinity,
                    height: 300,
                    padding: const EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Categories",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Gap(10),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(cate.length, (index) {
                              final item = cate[index];
                              return Padding(
                                padding: const EdgeInsets.only(left: 6.0),
                                child: GestureDetector(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (c) => Categories(),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(item.image, width: 75),
                                      Gap(5),
                                      Text(
                                        item.name,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
