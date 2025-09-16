import 'package:flutter/material.dart';
import 'package:product_finding_app/provider/favorite_provider.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavoriteProvider>(context);
    final products = provider.productsFav; // Favorites list

    return Scaffold(
      appBar: AppBar(

        title: const Text("Favorites"),
        backgroundColor: Colors.deepPurple,

      ),
      body:
      products.isEmpty
          ?  Center(
        child: Text(
          "No favorites yet!",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.network(
              products[index]["image"],
              height: 50,
              width: 50,
            ),
            title: Text(
              products[index]["title"],
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black,
              ),
            ),
            subtitle: Text(
              '\$${products[index]["price"]}',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                provider.toggleFavorite(products[index]);
              },
              icon: provider.isExist(products[index])
                  ? const Icon(Icons.favorite, color: Colors.red)
                  : const Icon(Icons.favorite_border),
            ),
          );
        },
      ),
    );
  }
}
