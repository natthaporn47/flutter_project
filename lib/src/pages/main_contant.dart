import 'package:flutter/material.dart';
import 'package:flutter_project/core/config/routes.dart';
import 'package:flutter_project/core/theme/light_color.dart';
import 'package:flutter_project/core/theme/theme.dart';
import 'package:flutter_project/src/model/data.dart';
import 'package:flutter_project/src/pages/category_item.dart';
import 'package:flutter_project/src/pages/product_item.dart';
import 'package:google_fonts/google_fonts.dart';

class MainContent extends StatefulWidget {
  const MainContent({Key? key}) : super(key: key);

  @override
  State<MainContent> createState() => _MainContentState();
}

class _MainContentState extends State<MainContent> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      child: SingleChildScrollView(
        //แนวของ ScrollView
        scrollDirection: Axis.vertical,
        // true = เมื่อเปิดหน้าจะแสดงเนื้อหา บนสุด ของ ScrollView
        // false = เมื่อเปิดหน้าจะแสดงเนื้อหา ล่างสุด ของ ScrollView
        reverse: false,
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _search(context),
            _categoryWidgetListView(context),
            //_categoryWidgetLitViewBuilder(context)
            SizedBox(height: 16),
            //_productWidgetFixedColumn(context)
            //_productWidgetMaxCrossAxisExtent(context)
            _productList(context),
          ],
        ),
      ),
    );
  }

  Widget _search(BuildContext context) {
    return Container(
      margin: AppTheme.padding,
      child: Row(
        children: [
          Expanded(child: _textField()),
          const SizedBox(width: 20),
          _icon(context, Icons.filter_list, color: Colors.black45),
        ],
      ),
    );
  }

  Widget _textField() {
    return Container(
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: LightColor.lightGrey.withAlpha(100),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: const TextField(
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "Search Products",
          hintStyle: TextStyle(fontSize: 12),
          contentPadding: EdgeInsets.only(
            left: 10,
            right: 10,
            bottom: 0,
            top: 5,
          ),
          prefixIcon: Icon(Icons.search, color: Colors.black54),
        ),
      ),
    );
  }

  Widget _icon(
    BuildContext context,
    IconData icon, {
    Color color = LightColor.iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(13)),
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: AppTheme.shadow,
      ),
      child: Icon(icon, color: color),
    );
  }

  // Widget _categoryWidgetListView(BuildContext context) {
  Widget _categoryWidgetListView(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: AppTheme.fullWidth(context),
      height: 80,
      child: ListView(
        scrollDirection: Axis.horizontal,
        reverse: false,
        children: AppData.categoryList
            .map(
              (category) =>
                  CategoryItem(category: category, onSelected: _onSelected),
            )
            .toList(),
      ),
    );
  }

  Widget _categoryWidgetLitViewBuilder(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: AppTheme.fullWidth(context),
      height: 200,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.vertical,
        reverse: false,
        itemCount: AppData.categoryList.length,
        itemBuilder: (ctx, index) {
          final category = AppData.categoryList[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Container(
              padding: AppTheme.hPadding,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(18)),
                color: category.isSelected
                    ? LightColor.background
                    : Colors.transparent,
                border: Border.all(
                  color: category.isSelected
                      ? LightColor.orange
                      : LightColor.grey,
                  width: category.isSelected ? 2 : 1,
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: category.isSelected
                        ? const Color(0xFFFBF2EF)
                        : Colors.white,
                    blurRadius: 10,
                    spreadRadius: 5,
                    offset: const Offset(5, 5),
                  ),
                ],
              ),
              child: Row(
                children: <Widget>[
                  Image.asset(category.image, height: 40),
                  Text(
                    category.name,
                    style: GoogleFonts.mulish(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: LightColor.titleTextColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _productWidgetFixedColumn(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: AppTheme.fullWidth(context),
      height: AppTheme.fullWidth(context) * .7,
      child: GridView(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // ขนาดแสดงของแนวrow
          childAspectRatio: 4 / 3,
          mainAxisSpacing: 30,
          crossAxisSpacing: 20,
        ),
        padding: const EdgeInsets.only(left: 20, right: 20),
        scrollDirection: Axis.vertical,
        reverse: false,
        children: AppData.productList
            .map(
              (product) => Container(
                color: Colors.amber,
                child: Center(child: Text(product.id.toString())),
              ),
            )
            .toList(),
      ),
    );
  }

  _productWidgetMaxCrossAxisExtent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: AppTheme.fullWidth(context),
      height: AppTheme.fullWidth(context) * .7,
      child: GridView(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 4 / 3,
          mainAxisSpacing: 30,
          crossAxisSpacing: 20,
        ),
        padding: const EdgeInsets.only(left: 20, right: 20),
        scrollDirection: Axis.vertical,
        reverse: false,
        children: AppData.productList
            .map(
              (product) => Container(
                color: Colors.red,
                child: Center(child: Text(product.id.toString())),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _productList(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: AppTheme.fullWidth(context),
      height: AppTheme.fullWidth(context) * .7,
      child: GridView(
        physics: const BouncingScrollPhysics(),
        clipBehavior: Clip.none,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          childAspectRatio: 4 / 3,
          mainAxisSpacing: 30,
          crossAxisSpacing: 20,
        ),
        padding: const EdgeInsets.only(left: 20, right: 20),
        scrollDirection: Axis.horizontal,
        children: AppData.productList
            .where(
              (element) =>
                  AppData.getSelectedCategory()?.name == element.category,
            )
            .map(
              (product) =>
                  ProductItem(product: product, onSelected: _onSelectedProduct),
            )
            .toList(),
      ),
    );
  }

  void _onSelected(dynamic category) {
    AppData.updateCategorySelected(category);
    setState(() {});
  }

  void _onSelectedProduct(item) {
    Navigator.of(context).pushNamed(Routes.detailPage);

    // Navigator.push(
    //     context,
    //     MaterialPageRoute(builder: (context) => const ProductDetailPage()),
    // );
  }
}
