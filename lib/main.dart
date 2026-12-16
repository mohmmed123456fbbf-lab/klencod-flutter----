import 'package:flutter/material.dart';

void main() {
  runApp(const StoreApp());
}

class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'متجري',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Directionality(
        textDirection: TextDirection.rtl, // لدعم اللغة العربية من اليمين لليسار
        child: HomePage(),
      ),
    );
  }
}

// نموذج المنتج
class Product {
  final String name;
  final double price;
  final IconData icon;

  Product({required this.name, required this.price, required this.icon});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // قائمة المنتجات المعروضة في المتجر
  final List<Product> products = [
    Product(name: 'ساعة ذكية', price: 45.0, icon: Icons.watch),
    Product(name: 'سماعات لاسلكية', price: 25.0, icon: Icons.headphones),
    Product(name: 'هاتف ذكي', price: 350.0, icon: Icons.smartphone),
    Product(name: 'حقيبة ظهر', price: 30.0, icon: Icons.backpack),
    Product(name: 'حذاء رياضي', price: 60.0, icon: Icons.directions_run),
    Product(name: 'نظارة شمسية', price: 20.0, icon: Icons.wb_sunny),
  ];

  // سلة المشتريات
  final List<Product> cart = [];

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تمت إضافة ${product.name} إلى السلة'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  double getTotalPrice() {
    return cart.fold(0, (sum, item) => sum + item.price);
  }

  void showCart() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text('سلة المشتريات',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const Divider(),
                Expanded(
                  child: cart.isEmpty
                      ? const Center(child: Text('السلة فارغة حالياً'))
                      : ListView.builder(
                          itemCount: cart.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: Icon(cart[index].icon),
                              title: Text(cart[index].name),
                              trailing: Text('${cart[index].price} \$'),
                            );
                          },
                        ),
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('المجموع: ${getTotalPrice()} \$',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('إتمام الطلب'),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المتجر الإلكتروني'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: showCart,
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${cart.length}',
                      style: const TextStyle(fontSize: 11, color: Colors.white),
                    ),
                  ),
                )
            ],
          )
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عرض منتجين في كل صف
          childAspectRatio: 0.85,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(product.icon, size: 50, color: Colors.blue),
                const SizedBox(height: 10),
                Text(product.name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${product.price} \$',
                    style: const TextStyle(color: Colors.green, fontSize: 15)),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => addToCart(product),
                  child: const Text('أضف للسلة'),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
