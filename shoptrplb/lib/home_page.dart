import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shoptrplb/GridPakaianWanita.dart';
import 'package:shoptrplb/GridPakaianPria.dart';
import 'package:shoptrplb/GridSepatuWanita.dart';
import 'package:shoptrplb/GridSepatuPria.dart';
import 'package:shoptrplb/GridElectronic.dart';
import 'package:shoptrplb/cart.dart';
import 'package:shoptrplb/onboarding.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();
  PageController bannerController = PageController();
  Timer? bannerTimer;
  int indexBanner = 0;
  List<dynamic> allProductList = [];
  int currentUserId = 0;

  @override
  void initState() {
    super.initState();

    _getUserId();
    getProductItem();

    bannerController.addListener(() {
      setState(() {
        indexBanner = bannerController.page?.round() ?? 0;
      });
    });
    bannerOnboarding();
  }

  Future<void> _getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String idStr = prefs.getString('id_user') ?? "0";
    if (mounted) {
      setState(() {
        currentUserId = int.parse(idStr);
      });
    }
  }

  Future<void> getProductItem() async {
    String urlProductItem =
        "http://10.0.2.2/servershop_farhan/allproductitem.php";
    // "http://farhanshop.duckdns.org/allproductitem.php";
    try {
      var response = await http.get(Uri.parse(urlProductItem));

      setState(() {
        allProductList = jsonDecode(response.body);
      });
    } catch (exp) {
      if (kDebugMode) {
        print(exp);
      }
    }
  }

  @override
  void dispose() {
    bannerTimer?.cancel();
    bannerController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void bannerOnboarding() {
    bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (indexBanner < 2) {
        indexBanner++;
      } else {
        indexBanner = 0;
      }
      bannerController.animateToPage(
        indexBanner,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> bannerList = [
      'lib/images/slide2.png',
      'lib/images/slide3.jpg',
      'lib/images/slide4.png',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Online Shop Farhan",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade400,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const OnboardingPage()),
            );
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            size: 22,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.info_rounded, size: 22, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => CartPage(userId: currentUserId),
                ),
              );
            },
            icon: const Icon(
              Icons.shopping_cart_rounded,
              size: 22,
              color: Colors.white,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const SizedBox(height: 5),
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Product ...",
                hintStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                suffixIcon: const Align(
                  widthFactor: 1.0,
                  heightFactor: 1.0,
                  child: Icon(Icons.search_rounded, color: Colors.black),
                ),
                prefixIcon: const Align(
                  widthFactor: 1.0,
                  heightFactor: 1.0,
                  child: Icon(Icons.filter_list_rounded, color: Colors.black),
                ),
                filled: true,
                fillColor: Colors.green.shade50,
                border: const OutlineInputBorder(
                  borderSide: BorderSide(width: 2.0, style: BorderStyle.solid),
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                ),
              ),
            ),

            const SizedBox(height: 5),
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: bannerController,
                itemCount: bannerList.length,
                itemBuilder: (context, index) {
                  return Image.asset(bannerList[index], fit: BoxFit.cover);
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.all(5),
              child: SizedBox(
                height: 100,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Card(
                      elevation: 5,
                      child: InkWell(
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'lib/images/elektronik.png',
                                height: 45,
                                width: 45,
                              ),
                              Text(
                                "Electronics",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridElectronic(),
                            ),
                          );
                        },
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'lib/images/sepatupria.png',
                                height: 45,
                                width: 45,
                              ),
                              Text(
                                "Man Shoes",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridSepatuPria(),
                            ),
                          );
                        },
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'lib/images/sepatuwanita.png',
                                height: 45,
                                width: 45,
                              ),
                              Text(
                                "Women Shoes",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridSepatuWanita(),
                            ),
                          );
                        },
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'lib/images/pakaianpria.png',
                                height: 45,
                                width: 45,
                              ),
                              Text(
                                "Men's Clothing",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridPakaianPria(),
                            ),
                          );
                        },
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: InkWell(
                        child: SizedBox(
                          height: 80,
                          width: 60,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'lib/images/pakaianwanita.png',
                                height: 45,
                                width: 45,
                              ),
                              Text(
                                "Women's Clothings",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const GridPakaianWanita(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(5),
              child: Column(
                children: <Widget>[
                  Text(
                    'Our Product List',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 5),
                  if (allProductList.isEmpty) ...[
                    const Center(
                      child: (Text(
                        "No Product Available",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.black,
                        ),
                      )),
                    ),
                  ] else ...[
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 5,
                            crossAxisSpacing: 5,
                          ),
                      itemCount: allProductList.length,
                      itemBuilder: (BuildContext context, index) {
                        final productItem = allProductList[index];
                        return GestureDetector(
                          // Aksi ketika produk diketuk
                          onTap: () {},
                          child: Card(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: Image.network(
                                    productItem['images'],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        productItem['name'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        '\Rp.${productItem['price']}',
                                        style: TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
