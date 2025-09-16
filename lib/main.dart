import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:product_finding_app/provider/favorite_provider.dart';
import 'package:product_finding_app/screens/favorite.dart';
import 'dart:convert';
import 'screens/home.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FavoriteProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Products'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<dynamic> productList=[];
  List<dynamic> filteredList=[];

  Future apiCall() async{
    http.Response response;
    response= await http.get(Uri.parse("https://fakestoreapi.com/products"));
    if(response.statusCode==200){
      setState(() {
        productList=jsonDecode(response.body);
        filteredList=productList;
      });
    }
  }
  @override
  void initState() {
    apiCall();
    super.initState();
  }
  void Search(String query) {
    final suggestions = productList.where((product) {
      final title = product["title"].toString().toLowerCase();
      final input = query.toLowerCase();
      return title.contains(input);
    }).toList();

    setState(() {
      filteredList = suggestions;
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(children: [ Container(
        height: 5,
        width: 5,
      ),
        TextField(
          decoration: InputDecoration(
            hintText: "Enter title",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: Search,
        ),
        Expanded(child: filteredList.isEmpty ? Center(
            child: CircularProgressIndicator()) : ListView.builder(
          itemCount: filteredList.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Image.network(
                filteredList[index]["image"],
                height: 50,
                width: 50,
              ),
              title: Text(
                filteredList[index]["title"],
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
              subtitle: Text(
                '\$${filteredList[index]["price"]}',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                ),
              ),
              trailing: IconButton(onPressed: () {
                provider.toggleFavorite(filteredList[index]);
              }
                ,
                icon: provider.isExist(filteredList[index]) ? Icon(
                  Icons.favorite, color: Colors.red,) : Icon(Icons.favorite),
              ),);
          },),)
      ],),
      drawer: NavigationDrawer(),
    );
  }
}


class NavigationDrawer extends StatelessWidget{
  const NavigationDrawer({Key? key}) :super (key:key);
  @override
  Widget build(BuildContext context)=> Drawer(
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildHeader(context),
          buildMenuItems(context),
        ],
      ),
    ),
  );

  buildHeader(BuildContext context) {
    return Container(
      color: Colors.deepPurple,
      padding: const EdgeInsets.all(16),
      child: const Text(
        "Menu",
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );

  }

  buildMenuItems(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.home_outlined),
          title: Text("Products"),
          onTap: (){

          },
          
        ),
        ListTile(
          leading: Icon(Icons.favorite_outline),
          title: Text("Favorites"),
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> FavoritePage()));
          },

        ),
        ListTile(
          leading: Icon(Icons.search_outlined),
          title: Text("Product Details"),
          onTap: (){},

        )
      ],
    );
  }

}

