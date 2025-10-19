import 'package:flutter/material.dart';
import 'package:flutter_application_1/prodcut.dart';
import 'package:flutter_application_1/cart.dart';
import 'package:flutter_application_1/appdrawer.dart';
import 'package:provider/provider.dart';
import 'info.dart';

class ShopPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Map<String, Product> products = {
      'p1': Product(
        id: 'p1',
        name: 'Blooming Aura',
        description: 'A fresh floral perfume with notes of jasmine and peony.',
        price: 49.99,
        imageUrl:
            'https://auraint.store/cdn/shop/files/10_ml_bottles_3.png?v=1751545509&width=1920',
      ),
      'p2': Product(
        id: 'p2',
        name: 'Midnight Oud',
        description: 'A deep, woody oud scent perfect for evening wear.',
        price: 89.50,
        imageUrl:
            'https://perfumeheaven.co.uk/cdn/shop/products/midnight-oud-eau-de-parfum-100ml-ard-al-zaafaran-perfume_2425a416-68bd-49fd-a613-b1855e9e0398.jpg?v=1668079330',
      ),
      'p3': Product(
        id: 'p3',
        name: 'Citrus Breeze',
        description: 'Light and zesty citrus notes for everyday freshness.',
        price: 39.00,
        imageUrl:
            'https://www.scentualperfumes.com/cdn/shop/files/02-1_jpg.webp?v=1749992750&width=1080',
      ),
      'p4': Product(
        id: 'p4',
        name: 'Vanilla Whisper',
        description: 'Warm vanilla and amber for a cozy, intimate scent.',
        price: 59.25,
        imageUrl:
            'https://divineperfumes.pk/cdn/shop/files/ZRP_6966.jpg?v=1745978430&width=1946',
      ),
      'p5': Product(
        id: 'p5',
        name: 'Ocean Mist',
        description: 'Aquatic, crisp and cooling. Ideal for daytime.',
        price: 44.00,
        imageUrl:
            'https://freyahome.co/cdn/shop/files/OM-1_RM.jpg?v=1686672665',
      ),
      'p6': Product(
        id: 'p6',
        name: 'Rosé Petal',
        description: 'Romantic rosy notes with a touch of musk.',
        price: 54.75,
        imageUrl:
            'https://ph-test-11.slatic.net/p/4d65bc8633d2c6ae552b6ace985c0342.jpg',
      ),
    };

    return Scaffold(
      backgroundColor: const Color(0xFFFFE4E1),
      appBar: AppBar(
        title: const Text('Perfume Shop'),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.pink.shade300,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.shopping_cart,
              color: Colors.white,
            ),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => CartPage()),
            ),
          ),
        ],
      ),

      drawer: AppDrawer(),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Container(
            width: double.infinity,
            height: 80,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1610992015734-6dff0f27fa59?q=80&w=1400&auto=format&fit=crop&ixlib=rb-4.0.3',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Color.fromARGB(255, 163, 21, 144).withOpacity(0.3),
              alignment: Alignment.center,
              child: const Text(
                'Discover Your Signature Scent ✨',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.pink.shade300,
              boxShadow: const [
                BoxShadow(
                  blurRadius: 10,
                  offset: Offset(0, 5),
                  color: Colors.black26,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Products',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.pink.shade400,
                      ),
                      child: const Text('Default'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.pink.shade400,
                      ),
                      child: const Text('Price Low to High'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products.values.elementAt(index);
                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 8,
                        color: Color.fromARGB(66, 240, 240, 240),
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    title: Row(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(product.imageUrl),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(width: 10),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: Colors.pink.shade400,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                product.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.add_shopping_cart),
                              color: Colors.pink.shade400,
                              onPressed: () {
                                Provider.of<CartProvider>(context, listen: false)
                                    .addItem(product);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('${product.name} added to cart!'),
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: Colors.pink.shade300,
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline),
                              color: Colors.pink.shade400,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ProductInfoPage(product: product),
                                  ),
                                );
                              },
                            ),
                          ],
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
