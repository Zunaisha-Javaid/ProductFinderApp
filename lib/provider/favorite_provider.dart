import 'package:flutter/material.dart';
class FavoriteProvider extends ChangeNotifier {
  List<dynamic> productsFav=[];
  List<dynamic> get Favs => productsFav;

  void toggleFavorite(dynamic product){
    final isExist= productsFav.contains(product);
    if(isExist){
      productsFav.remove(product);
    }
    else{
      productsFav.add(product);
    }
    notifyListeners();

  }
  bool isExist(dynamic product){
    final isExist= productsFav.contains(product);
    return isExist;
  }
  void clearFav(){
    productsFav=[];
    notifyListeners();
  }
}