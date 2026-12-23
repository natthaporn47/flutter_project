import 'package:flutter/material.dart';
import 'package:flutter_project/core/config/routes.dart';
import 'package:flutter_project/core/theme/light_color.dart';
import 'package:flutter_project/core/theme/theme.dart';
import 'package:flutter_project/core/widgets/extentions.dart';
import 'package:flutter_project/core/widgets/title_text.dart';
import 'package:flutter_project/src/model/data.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xfffbfbfb),
                Color(0xfff7f7f7),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: <Widget>[
              Column(
                children: <Widget>[
                  _appBar(context),
                  _productImage(),
                  _productImageThumbnail(context),
                ],
              ),
              _detailWidget(),
              _addToCartButton(context),
            ],
          ),
        ),
      ),
      //floatingActionButton: _floatingButton(context),
    );
  }

  Widget _detailWidget() {
    return Container(
      child: DraggableScrollableSheet(
        maxChildSize: 0.8,
        initialChildSize: .53,
        minChildSize: .53,
        builder: (BuildContext context, ScrollController scrollController) {
          return Container(
            padding: AppTheme.padding.copyWith(bottom: 0),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
              color: Colors.white,
            ),
            child: NotificationListener<OverscrollIndicatorNotification>(
              onNotification: (overScroll) {
                overScroll.disallowIndicator();
                return true;
              },
              child: _bottomSheetContent(
                scrollController,
                const BouncingScrollPhysics(),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _bottomSheetContent(
      ScrollController scrollController, ScrollPhysics? physics) {
    return SingleChildScrollView(
      controller: scrollController,
      physics: physics,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          const SizedBox(height: 5),
          Container(
            alignment: Alignment.center,
            child: Container(
              width: 50,
              height: 5,
              decoration: const BoxDecoration(
                color: LightColor.iconColor,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _productTitle(),
          const SizedBox(height: 20),
          _availableSize(),
          const SizedBox(height: 20),
          _availableColor(),
          const SizedBox(height: 20),
          _description(),
        ],
      ),
    );
  }

  Widget _productTitle() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        const TitleText(text: "NIKE AIR MAX 200", fontSize: 25),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const <Widget>[
                TitleText(
                  text: r"$ ",
                  fontSize: 18,
                  color: LightColor.red,
                ),
                TitleText(
                  text: "240",
                  fontSize: 25,
                ),
              ],
            ),
            Row(
              children: const <Widget>[
                Icon(Icons.star,
                    color: LightColor.yellowColor, size: 17),
                Icon(Icons.star,
                    color: LightColor.yellowColor, size: 17),
                Icon(Icons.star,
                    color: LightColor.yellowColor, size: 17),
                Icon(Icons.star,
                    color: LightColor.yellowColor, size: 17),
                Icon(Icons.star, color: Colors.grey, size: 17),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _sizeWidget(String text, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? LightColor.orange : Colors.transparent,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        border: isSelected
            ? null
            : Border.all(
          color: LightColor.iconColor,
          width: 1,
        ),
      ),
      child: TitleText(
        text: text,
        fontSize: 16,
        color: isSelected ? Colors.white : LightColor.black,
      ),
    );
  }

  Widget _availableSize() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const TitleText(text: "Available Size", fontSize: 14),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _sizeWidget("US 6"),
            const SizedBox(width: 20),
            _sizeWidget("US 7", isSelected: true),
            const SizedBox(width: 20),
            _sizeWidget("US 8"),
            const SizedBox(width: 20),
            _sizeWidget("US 9"),
          ],
        ),
      ],
    );
  }
  Widget _colorWidget(Color color, {bool isSelected = false}){
    return CircleAvatar(
      radius: 12,
      backgroundColor: color.withAlpha(150),
      child: isSelected? Icon(
        Icons.check_circle,
        color: color,
        size: 18,
      )
          : CircleAvatar(radius: 7, backgroundColor: color,)
    );
  }

  Widget _availableColor() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const TitleText(text: "Available Color", fontSize: 14,),
        const SizedBox(height: 20,),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            _colorWidget(LightColor.yellowColor, isSelected: true),
            const SizedBox(width: 30),
            _colorWidget(LightColor.lightBlue),
            const SizedBox(width: 30),
            _colorWidget(LightColor.black),
            const SizedBox(width: 30),
            _colorWidget(LightColor.red),
            const SizedBox(width: 30),
            _colorWidget(LightColor.skyBlue),
            const SizedBox(width: 30),
        ]),
      ],
    );
  }

  Widget _description() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        TitleText(text: "Description", fontSize: 14,),
        SizedBox(height: 20,),
        TitleText(text: "This is product description", fontSize: 14,
            fontWeight: FontWeight.w400,)
      ],
    );
  }

  Widget _appBar(BuildContext context) {
    return Container(
      padding: AppTheme.padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _icon(
            context,
            Icons.arrow_back_ios,
            color: Colors.black54,
            size: 15,
            padding: 12,
            isOutline: true,
            onPressed: (){
              //Navigate back
              Navigator.of(context).pop();
            }
          ),
          _icon(
            context,
            Icons.shopping_basket,
            color: LightColor.grey.withOpacity(0.7),
            size: 15,
            padding: 4,
            isOutline: false, onPressed: () {
              Navigator.of(context).pushNamed(Routes.shoppingCartPage);
          }
          ),
        ],
      ),
    );
  }

  Widget _icon(
      BuildContext context,
      IconData icon,{
      double padding = 10,
      Color color = LightColor.iconColor,
      double size = 20,
      bool isOutline = false,
      Function? onPressed,}) {
    return Container(
      height: 40,
      width: 40,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        border: Border.all(
          color: LightColor.iconColor, // style
          style: isOutline ? BorderStyle.solid : BorderStyle.none,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(13)),
        color: isOutline ? Colors.transparent : Theme.of(context).scaffoldBackgroundColor,
        boxShadow: const [
          BoxShadow(
            color: Color(0xFFF8F8f8),
            blurRadius: 5,
            spreadRadius: 10,
            offset: Offset(5, 5),
          )
        ]
      ),
      child: Padding(
          padding: EdgeInsets.only(left: icon == Icons.arrow_back_ios ? 2 : 0),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Icon(icon, color: color, size: size),
              ),
              if(icon == Icons.shopping_basket)
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    width: 18,
                    height: 18,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: LightColor.orange),
                      color: LightColor.orange.withOpacity(0.9),
                    ),
                    child: const TitleText(
                        text: "1",
                        color: Colors.white,
                        fontSize: 10,),
                  ),
                )
            ],
          )
      ),
    ).ripple((){
      if (onPressed != null){
        onPressed();
      }
    },
    borderRadius: BorderRadius.all(Radius.circular(13)),
    );
  }

  Widget _productImage() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        TitleText(text: "AIR",
          fontSize: 160,
          color: LightColor.lightGrey,
        ),
        Image.asset("assets/show_1.png"),
      ],
    );
  }

  Widget _productImageThumbnail(BuildContext context) {
    return Container(
      margin:const EdgeInsets.symmetric(vertical: 8),
      width: double.infinity,
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: AppData.showThumbnailList.map((e) => _thumbnail(e)).toList(),
      ),
    );
  }

  Widget _thumbnail(String image) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height: 40,
        width: 50,
        decoration: BoxDecoration(
          border: Border.all(
            color: LightColor.grey
          ),
          borderRadius: const BorderRadius.all(Radius.circular(13)),
        ),
        child: Image.asset(image),
      ).ripple((){},
          borderRadius: const BorderRadius.all(Radius.circular(13))),
    );
  }

  Widget _floatingButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: (){
        Navigator.of(context).pushNamed(Routes.shoppingCartPage);
      },
      backgroundColor: LightColor.orange,
      shape: const CircleBorder(),
      child: Icon(
        Icons.shopping_basket,
        //color: Theme.of(context).floatingActionButtonTheme.backgroundColor,
        color: Colors.white,
      ),
    );
  }

  Widget _addToCartButton(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                const Color(0xfffbfbfb).withOpacity(1.0),
                const Color(0xfff7f7f7).withOpacity(1.0),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
          )
        ),
        child: SizedBox(
          width: 310.5,
          height: 46,
          child: ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                backgroundColor:
                MaterialStateProperty.all<Color>(LightColor.orange),
              ),
            child: Container(
              alignment: Alignment.center,
              child: const TitleText(
                  text: 'Add to cart',
                  color: LightColor.background,
                  fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

}