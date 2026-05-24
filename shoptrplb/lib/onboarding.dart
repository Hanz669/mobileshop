import 'package:flutter/material.dart';
// import 'package:shoptrplb/home_page.dart';
import 'package:shoptrplb/login.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController page = PageController();
  int indexPage = 0;

  List<Map<String, String>> onboardData = [
    {
      "title": "Welcome to Shoop Farhan App",
      "subtitle": "Welcome to Shoop Farhan App",
      "image":
          "https://static.vecteezy.com/system/resources/thumbnails/010/925/820/small/colorful-welcome-design-template-free-vector.jpg",
    },
    {
      "title": "View a wide range of products",
      "subtitle": "Welcome to Shoop Farhan App",
      "image":
          "https://cdn3d.iconscout.com/3d/premium/thumb/announcement-of-product-discounts-in-e-commerce-3d-icon-png-download-6241789.png",
    },
    {
      "title": "Easy and Secure Payment",
      "subtitle": "Welcome to Shopp Farhan App",
      "image":
          "https://img.freepik.com/free-vector/credit-card-payment-concept-landing-page_52683-24768.jpg?semt=ais_hybrid&w=740&q=80",
    },
    {
      "title": "Fast Delivery",
      "subtitle": "Welcome to Shopp Farhan App",
      "image":
          "https://cdni.iconscout.com/illustration/premium/thumb/fast-delivery-by-scooter-illustration-svg-png-download-2206499.png",
    },
    {
      "title": "Get Started",
      "subtitle": "Welcome to Shopp Farhan App",
      "image":
          "https://cdn3d.iconscout.com/3d/premium/thumb/start-button-3d-icon-png-download-11171754.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            child: PageView.builder(
              controller: page,
              itemCount: onboardData.length,
              onPageChanged: (index) {
                setState(() {
                  indexPage = index;
                });
              },
              itemBuilder: (context, index) {
                return OnboardLayout(
                  title: "${onboardData[index]["title"]}",
                  subtitle: "${onboardData[index]["subtitle"]}",
                  image: "${onboardData[index]["image"]}",
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  width: 100,
                  child: indexPage == onboardData.length - 1
                      ? TextButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          child: Text("Get Started"),
                        )
                      : const SizedBox.shrink(),
                ),

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardData.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: indexPage == index
                              ? Colors.blueAccent
                              : Colors.black45,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  width: 100,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      onPressed: () {
                        if (indexPage < onboardData.length - 1) {
                          page.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        } else {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        }

                        // page.nextPage(
                        //   duration: const Duration(milliseconds: 300),
                        //   curve: Curves.easeIn,
                        // );
                        // indexPage++;
                        // setState(() {});
                      },
                      icon: const Icon(Icons.arrow_forward),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardLayout extends StatelessWidget {
  const OnboardLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  final String title;
  final String subtitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Image.network(image, height: 350, width: 300),
        const SizedBox(height: 10),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 5),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
