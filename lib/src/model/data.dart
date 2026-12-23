import 'package:flutter_project/src/model/category.dart';
import 'package:flutter_project/src/model/product.dart';

class AppData{
  static List<Category> categoryList = [
    Category(id: 1, name: "Sneakers", image: 'assets/Sneakers.png',
      isSelected: true),
    Category(id: 2, name: "Jacket", image: 'assets/a.png'),
    Category(id: 3, name: "Watch", image: 'assets/b.png'),
    Category(id: 4, name: "Watch", image: 'assets/b.png'),
  ];

  static List<Product> productList = [
    Product(
      id: 1,
      name: 'Nike Air Max 200',
      price: 240.00,
      isSelected: true,
      isliked: false,
      image: 'assets/show_1.png',
      category: "Sneakers"),
    Product(
        id: 2,
        name: 'Nike Air Max 977',
        price: 220.00,
        isliked: false,
        image: 'assets/shoe2.png',
        category: "Sneakers"),
    Product(
        id: 3,
        name: 'Nike Jacket',
        price: 220.00,
        isliked: false,
        image: 'assets/a.png',
        category: "Jacket"),
  ];

  static List<Product> cartList = [
    Product(
      id: 1,
      name: 'Nike Air Max 200',
      price: 240.00,
      isSelected: true,
      isliked: false,
      image: 'assets/show_1.png',
      category: "Trending Now",
    ),
    Product(
      id: 2,
      name: 'Nike Air Max 977',
      price: 220.00,
      isliked: false,
      image: 'assets/Sneakers.png',
      category: "Trending Now",
    ),
    Product(
      id: 1,
      name: 'Nike Air Max 96789',
      price: 180.00,
      isliked: false,
      image: 'assets/shoe4.png',
      category: "Trending Now",
    ),
    Product(
      id: 2,
      name: 'Nike Air Max 87',
      price: 230.00,
      isliked: false,
      image: 'assets/shoe2.png',
      category: "Trending Now",
    ),
  ];

  static List<String> showThumbnailList = [
    "assets/show_1.png",
    "assets/show_1.png",
    "assets/show_1.png",
    "assets/show_1.png",
  ];

  static updateCategorySelected(Category category){
    final selectedCategory = getSelectedCategory();
    selectedCategory?.isSelected = false;
    category.isSelected = true;
    
    final productListByCategory = productList.where((element) => element.category == category.name).toList();
    updateProductSelected(productListByCategory[0]);
  }
  static Category? getSelectedCategory(){
    try{
      return categoryList.firstWhere((element) => element.isSelected);
    }catch (e){
      return null;
    }
  }
  static void updateProductSelected(Product product){
      final selectedProduct = getSelectedProduct();
      selectedProduct?.isSelected = false;
      product.isSelected = true;
  }

  static Product? getSelectedProduct(){
    try {
      return productList.firstWhere((element) => element.isSelected);
    }catch (e){
      return null;
    }
  }

  static double getPrice(){
    double price = 0;
    for (var x in cartList){
      price += x.price * x.id;
    }
    return price;
  }
}