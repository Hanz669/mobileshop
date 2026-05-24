import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shoptrplb/home_page.dart';

class CartPage extends StatefulWidget {
  final int userId;
  const CartPage({required this.userId, super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<dynamic> cartData = [];
  bool isLoading = true;

  Future<void> getCartData() async {
    String urlCart =
        "http://10.0.2.2/servershop_farhan/get_cart.php?user_id=${widget.userId}";
    // "http://farhanshop.duckdns.org/get_cart.php?user_id=${widget.userId}";
    try {
      var response = await http.get(Uri.parse(urlCart));
      if (mounted) {
        setState(() {
          var decodedData = jsonDecode(response.body);
          cartData = decodedData['cart'] ?? [];
          isLoading = false;
        });
      }
    } catch (exp) {
      if (kDebugMode) print("Error Get Cart: $exp");
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> updateQuantity(String cartId, int newQty) async {
    String urlUpdate = "http://10.0.2.2/servershop_farhan/update_cart.php";
    // String urlUpdate = "http://farhanshop.duckdns.org/update_cart.php";
    try {
      await http.post(
        Uri.parse(urlUpdate),
        body: {"cart_id": cartId, "quantity": newQty.toString()},
      );
      getCartData();
    } catch (exp) {
      if (kDebugMode) print("Error Update: $exp");
    }
  }

  Future<void> removeItem(String cartId) async {
    String urlRemove = "http://10.0.2.2/servershop_farhan/remove_cart.php";
    // String urlRemove = "http://farhanshop.duckdns.org/remove_cart.php";
    try {
      await http.post(Uri.parse(urlRemove), body: {"cart_id": cartId});
      getCartData();
    } catch (exp) {
      if (kDebugMode) print("Error Remove: $exp");
    }
  }

  @override
  void initState() {
    super.initState();
    getCartData();
  }

  @override
  Widget build(BuildContext context) {
    double totalHarga = 0;
    for (var item in cartData) {
      totalHarga +=
          (double.parse(item['price'].toString()) *
          double.parse(item['quantity'].toString()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Shopping Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade400,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomePage()),
          ),
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartData.isEmpty
          ? const Center(
              child: Text(
                "No Product Available",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(5),
                    itemCount: cartData.length,
                    itemBuilder: (context, index) {
                      final item = cartData[index];
                      return Card(
                        elevation: 5,
                        margin: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 5,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  item['images'],
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['name'],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "Rp. ${item['price']}",
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            int q = int.parse(
                                              item['quantity'].toString(),
                                            );
                                            if (q > 1) {
                                              updateQuantity(
                                                item['id'].toString(),
                                                q - 1,
                                              );
                                            }
                                          },
                                          child: Icon(
                                            Icons.remove_circle_outline,
                                            size: 22,
                                            color: Colors.green.shade400,
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          child: Text(
                                            item['quantity'].toString(),
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),

                                        InkWell(
                                          onTap: () {
                                            int q = int.parse(
                                              item['quantity'].toString(),
                                            );
                                            updateQuantity(
                                              item['id'].toString(),
                                              q + 1,
                                            );
                                          },
                                          child: Icon(
                                            Icons.add_circle_outline,
                                            size: 22,
                                            color: Colors.green.shade400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () =>
                                    removeItem(item['id'].toString()),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Total Payment",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          Text(
                            "Rp. ${totalHarga.toInt()}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade400,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: const Text(
                          "Checkout",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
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
