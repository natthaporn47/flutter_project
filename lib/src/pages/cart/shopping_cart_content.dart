import 'package:flutter/material.dart';
import 'package:flutter_project/core/theme/light_color.dart';
import 'package:flutter_project/core/theme/theme.dart';
import 'package:flutter_project/core/widgets/title_text.dart';
import 'package:flutter_project/src/model/data.dart';
import 'package:flutter_project/src/model/product.dart';

class ShoppingCartContent extends StatelessWidget {
  const ShoppingCartContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppTheme.padding,
      child: Column(
        children: [
          _cartItems(),
          const Divider(
            thickness: 1,
            height: 70,
          ),
          _price(),
          const SizedBox(height: 30,),
          _submitButton(context),
        ],
      ),
    );
  }

  Widget _cartItems() {
    return Column(
      children: AppData.cartList.map((e) => _cartItem(e)).toList(),
    );
  }

  Widget _cartItem(Product model) {
    return SizedBox(
      height: 80,
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 1.2,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.bottomLeft,
                child: SizedBox(
                  width: 70,
                  height: 70,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: LightColor.lightGrey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      )
                    ],
                  ),
                )
                ),
                Positioned(
                  left: -20,
                  bottom: -20,
                  child: Image.asset(model.image,height: 114, width: 127,),
                )
              ],
            ),
          ),
          Expanded(
              child: ListTile(
                title: TitleText(
                    text: model.name,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                ),
                subtitle: Row(
                  children: [
                    const TitleText(
                        text: '\$',
                        fontSize: 12,
                        color: LightColor.orange,
                    ),
                    const SizedBox(width: 2,),
                    TitleText(
                      text: model.price.toString(),
                      fontSize: 14,
                    ),
                  ],
                ),
                trailing: Container(
                  width: 35,
                  height: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: LightColor.lightGrey.withAlpha(150),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TitleText(text: "x${model.id}", fontSize: 12,),
                ),
              )
          ),
        ],
      ),
    );
  }

  Widget _price() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TitleText(
          text: "${AppData.cartList.length} Items",
          color: LightColor.lightBlue,
          fontSize: 14,
          fontWeight: FontWeight.w500,),
        TitleText(
          text: "${AppData.getPrice()}",
          fontSize: 18,),
      ],
    );
  }

  Widget _submitButton(BuildContext context) {
    return Column(
      children: [
        TextButton(
            onPressed: () {},
            style: ButtonStyle(
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
                )
              ),
              backgroundColor: MaterialStateProperty.all(LightColor.orange),
            ),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 4),
              width: AppTheme.fullWidth(context) * .75,
              child: const TitleText(
                  text: "Buy",
                color: LightColor.background,
                fontWeight: FontWeight.w500,
              ),
            ),
        ),
        // const SizedBox(height: 8,),
        // _submitButtonWithElevatedButton(),
      ],
    );
  }

  Widget _submitButtonWithElevatedButton() {
    return SizedBox(
      width: 318,
      height: 46,
      child: ElevatedButton(
          onPressed: (){},
          style: ButtonStyle(
            shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)
                )
            ),
            backgroundColor: MaterialStateProperty.all(LightColor.orange),
          ),
        child: Container(
          alignment: Alignment.center,
          child: const TitleText(
            text: "Buy",
            color: LightColor.background,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

