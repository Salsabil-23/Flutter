import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String imageUrl;
  final int price;

  CartItem({required this.id, required this.imageUrl, required this.price});
}

class CartPage extends StatefulWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<CartItem> items = [
    CartItem(
      id: '1',
      imageUrl: 'assets/images/dmc5.jpg',
      price: 200,
    ),
    CartItem(
      id: '2',
      imageUrl: 'assets/images/re8.jpg',
      price: 200,
    ),
    CartItem(
      id: '3',
      imageUrl: 'assets/images/nfs.jpg',
      price: 100,
    ),
  ];

  int get total => items.fold(0, (sum, it) => sum + it.price);

  void removeItem(String id) {
    setState(() {
      items. removeWhere((it) => it.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Panier'),
        elevation: 0,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Barre Total
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Spacer(),
                Text(
                  'Total : $total TND',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 22,
                    color: Colors. black87,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1),

          // Liste des items
          Expanded(
            child: items.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 30),
                  Text(
                    'Votre panier est vide',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: Colors. grey.shade300, width: 1),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Row(
                      children: [
                        // Icône corbeille
                        GestureDetector(
                          onTap: () => removeItem(item.id),
                          child: Container(
                            width: 40,
                            height: 40,
                            child: const Icon(
                              Icons.restore_from_trash_rounded,
                              color: Colors.black,
                              size: 40,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Image du produit
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image. asset(
                            item. imageUrl,
                            width: 150,
                            height: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 150,
                                height: 70,
                                color: Colors.grey.shade300,
                                child: const Icon(Icons.broken_image, size: 20),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Prix
                        Expanded(
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              '${item.price} TND',
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}