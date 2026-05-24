import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shoptrplb/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GridPakaianWanita extends StatefulWidget {
  const GridPakaianWanita({super.key});

  @override
  State<GridPakaianWanita> createState() => _GridPakaianWanitaState();
}

class _GridPakaianWanitaState extends State<GridPakaianWanita> {
  List<dynamic> pakaianPriaData = [];
  Future<void> getPakaianWanitaData() async {
    String urlPakaianWanita =
        // "http://10.0.2.2/servershop_farhan/gridpakaianwanita.php";
        "http://farhanshop.duckdns.org/gridpakaianwanita.php";
    try {
      var response = await http.get(Uri.parse(urlPakaianWanita));
      setState(() {
        pakaianPriaData = jsonDecode(response.body);
      });
    } catch (exp) {
      if (kDebugMode) {
        print(exp);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getPakaianWanitaData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Womenswear Products",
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
              MaterialPageRoute(builder: (context) => const HomePage()),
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
            icon: const Icon(
              Icons.shop_outlined,
              size: 22,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 0.95,
          ),
          itemCount: pakaianPriaData.length,
          itemBuilder: (BuildContext context, index) {
            final item = pakaianPriaData[index];
            return GestureDetector(
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => DetailPakaianWanita(item: item),
                  ),
                );
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Image.network(
                      item['images'],
                      height: 125,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                      child: Text(
                        item['name'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "Rp. ${item['price']}",
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),

                          Row(
                            children: <Widget>[
                              const Icon(
                                Icons.favorite,
                                size: 13,
                                color: Colors.red,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Rp. ${item['promo']}",
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                            ],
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
      ),
    );
  }
}

class DetailPakaianWanita extends StatelessWidget {
  const DetailPakaianWanita({super.key, required this.item});

  final Map<String, dynamic> item;

  Future<void> addToCart(BuildContext context) async {
    // String urlAdd = "http://10.0.2.2/servershop_farhan/add_to_cart.php";
    String urlAdd = "http://farhanshop.duckdns.org/add_to_cart.php";

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String idUser = prefs.getString('id_user') ?? "0";

      if (idUser == "0") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Silakan login terlebih dahulu")),
        );
        return;
      }

      var response = await http.post(
        Uri.parse(urlAdd),
        body: {
          "user_id": idUser,
          "product_id": item['id'].toString(),
          "quantity": "1",
        },
      );

      var data = jsonDecode(response.body);
      if (data['status'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Berhasil ditambahkan ke keranjang"),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (kDebugMode) print("Error Add to Cart: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          item['name'],
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey.shade400,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const GridPakaianWanita(),
              ),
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
            icon: const Icon(
              Icons.shop_outlined,
              size: 22,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
            child: Image.network(
              item['images'],
              height: 300,
              width: 335,
              fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(30, 15, 5, 0),
            child: Text(
              "Prodcut Description",
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(30, 0, 0, 20),
            child: Text(
              item['description'],
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(30, 0, 25, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  "Rp. ${item['price']}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.blue,
                  ),
                ),
                Row(
                  children: <Widget>[
                    Icon(Icons.favorite, color: Colors.red, size: 12),
                    Text(
                      "Rp. ${item['promo']}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(30, 0, 0, 20),
            child: Text(
              "Tersisa ${item['stock']}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.blue,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(120, 40, 0, 5),
            child: ElevatedButton(
              onPressed: () => addToCart(context),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                "Add To Chart",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
