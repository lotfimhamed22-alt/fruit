import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruit/colors.dart';
import 'package:fruit/customcard.dart';
import 'package:fruit/model/category.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    "assets/fruits/fruit.png",
    "assets/fruits/Slider 2.png",
    "assets/fruits/Slider 3.png",
  ];
  List<CategoryModel> categoy = [
    CategoryModel(name: "Fruits", image: "assets/category/fruits.png"),
    CategoryModel(name: "Milk & egg", image: "assets/category/egg&cheese.png"),
    CategoryModel(name: "Beverages", image: "assets/category/Beverages.png"),
    CategoryModel(name: "Laundry", image: "assets/category/Laundry.png"),
  ];

  List<ProductModel> product = [
    ProductModel(
      image: "assets/category/banana.png",
      name: "Banana",
      rate: "4.8",
      rateCount: "287",
      price: "\$ 3.9",
    ),
    ProductModel(
      image: "assets/category/paper.png",
      name: "Pepper",
      rate: "4.8",
      rateCount: "287",
      price: "\$ 2.9",
    ),
    ProductModel(
      image: "assets/category/orange.png",
      name: "Orange",
      rate: "4.8",
      rateCount: "287",
      price: "\$ 3.9",
    ),
  ];

  List basketList = [];

  void toggleSelect(ProductModel product) {
    setState(() {
      if (basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  bool isSelected(ProductModel product) => basketList.contains(product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            SvgPicture.asset("assets/icon/motor.svg"),
            SizedBox(width: 10),
            Text("61 Hopper street..", style: TextStyle(fontSize: 18)),
            SizedBox(width: 10),
            SvgPicture.asset("assets/icon/arrow_down.svg"),
            Spacer(),
            SvgPicture.asset("assets/icon/basket.svg"),
          ],
        ),
        backgroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          children: [
            CarouselSlider.builder(
              itemCount: items.length,
              itemBuilder:
                  (BuildContext context, int itemIndex, int pageViewIndex) =>
                      Image.asset(items[itemIndex]),
              options: CarouselOptions(
                height: 150,
                initialPage: 0,
                enableInfiniteScroll: true,
                autoPlayInterval: Duration(milliseconds: 100),
                autoPlay: true,
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.linear,
                aspectRatio: 1,
                enlargeCenterPage: true,
                enlargeFactor: 0.5,
              ),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ...List.generate(categoy.length, (index) {
                  return Column(
                    children: [
                      Image.asset(categoy[index].image, width: 70),
                      SizedBox(height: 10),
                      Text(
                        categoy[index].name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  );
                }),
              ],
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Fruits",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primary,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...List.generate(product.length, (index) {
                    return Customcard(
                      image: product[index].image,
                      name: product[index].name,
                      rate: product[index].rate,
                      rateCount: product[index].rateCount,
                      price: product[index].price,
                      onTap: () {
                        toggleSelect(product[index]);
                      },
                      icon: isSelected(product[index])
                          ? Icons.close
                          : Icons.add,
                    );
                  }),
                ],
              ),
            ),

            Container(
              width: 405,
              height: 60,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Row(
                children: [
                  ...List.generate(basketList.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3.0),
                      child: CircleAvatar(
                        radius: 22,
                        child: Image.asset(basketList[index].image, width: 70),
                      ),
                    );
                  }),
                  Spacer(),
                  VerticalDivider(
                    color: Colors.white,
                    thickness: 2,
                    radius: BorderRadius.circular(20),
                    indent: 6,
                    endIndent: 6,
                  ),
                  Text(
                    "View Basket",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 9),
                  Badge(
                    label: Text("${basketList.length}"),
                    child: SvgPicture.asset(
                      "assets/icon/basket.svg",
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// CircleAvatar(
//                       radius: 22,
//                       child: Image.asset(
//                         "assets/category/paper.png",
//                         width: 70,
//                       ),
//                     ),