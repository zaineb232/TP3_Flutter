import 'package:flutter/material.dart';
import 'main.dart';
import 'details_page.dart';

class HomePage extends StatelessWidget {
  final List<Product> products = [
    Product('Ordinateur HP', 35000, 'Ordinateur portable 16Go RAM'),
    Product('Smartphone Android', 12000, 'Smartphone dernière génération'),
    Product('Casque audio Sony', 2500, 'Casque sans fil Bluetooth'),
    Product('Montre connectée Huawei', 4500, 'Montre connectée avec suivi santé'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Catalogue de produits')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.name),
            subtitle: Text('${product.price} MAD'),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsPage(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
