import 'package:flutter/material.dart';
import 'package:flutter_project/main.dart';
import 'package:flutter_project/src/pages/cart/shopping_cart_page.dart';
import 'package:flutter_project/src/pages/detail/product_detail_page.dart';
import 'package:get/get.dart';

class Routes{
  static const rootPage = "/";
  static const detailPage = "/detail";
  static const shoppingCartPage = "/shopping-cart";

  // static Map<String, WidgetBuilder> getRoute(){
  //   return <String, WidgetBuilder>{
  //     rootPage : (_) => MyHomePage(),
  //     detailPage : (_) => const ProductDetailPage(),
  //     shoppingCartPage : (_) => const ShoppingCartPage(),
  //   };
  // }

  static List<GetPage> getPageRoute(){
    return [
      GetPage(name: rootPage, page: () => MyHomePage()),
      GetPage(name: detailPage, page: () => const ProductDetailPage()),
      GetPage(name: shoppingCartPage, page: () => const ShoppingCartPage()),
    ];
  }
}
