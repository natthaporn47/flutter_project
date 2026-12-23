import 'package:flutter/material.dart';
import 'package:flutter_project/core/widgets/header.dart';
import 'package:flutter_project/src/pages/cart/shopping_cart_content.dart';

class ShoppingCartPage extends StatelessWidget {
  const ShoppingCartPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Header(headLine1: 'Shopping', headLine2: 'Cart'),
            Expanded(child: ShoppingCartContent()),
          ],
        ),),
    );
  }
}

