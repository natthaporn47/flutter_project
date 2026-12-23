import 'package:flutter/material.dart';
import 'package:flutter_project/core/config/routes.dart';
import 'package:flutter_project/core/theme/light_color.dart';
import 'package:flutter_project/core/theme/theme.dart';
import 'package:flutter_project/core/widgets/header.dart';
import 'package:flutter_project/core/widgets/title_text.dart';
import 'package:flutter_project/src/main_controller.dart';
import 'package:flutter_project/src/pages/main_contant.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      //theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      theme: AppTheme.lightTheme.copyWith(
        textTheme: GoogleFonts.mulishTextTheme(
          Theme.of(context).textTheme,
        )
      ),
      //home: const MyHomePage(),
      //routes: Routes.getRoute(),
      //unknownRoute: GetPage('/notfound', page: () => UnknownPage()),
      getPages: Routes.getPageRoute(),
      initialRoute: Routes.rootPage,
    );
  }
}

class MyHomePage extends StatelessWidget {
  MyHomePage({Key? key}): super(key: key);
  final _mainController = MainController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Header(headLine1: 'Our', headLine2: 'Products'),
            Expanded(child: MainContent()),
          ],
        ),
      ),
        floatingActionButton: _floatingButton(context)
    );
  }
  Widget _title() {
    return Padding(
      padding: AppTheme.padding,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Our",
            style: GoogleFonts.mulish().copyWith(
              fontSize: 27,
              fontWeight: FontWeight.w400, //ความหนา
              color: LightColor.titleTextColor,
            )
          ),
          Text(
            "Product",
            style: GoogleFonts.mulish().copyWith(
            fontSize: 27,
            fontWeight: FontWeight.w700,
            color: LightColor.titleTextColor,
          ),),
        ],
      ),
    );
  }
  // Widget _floatingButton(BuildContext context) {
  //   return FloatingActionButton(
  //     onPressed: (){
  //       Navigator.of(context).pushNamed(Routes.shoppingCartPage);
  //     },
  //     backgroundColor: LightColor.orange,
  //     shape: const CircleBorder(),
  //     child: Icon(
  //       Icons.shopping_basket,
  //       //color: Theme.of(context).floatingActionButtonTheme.backgroundColor,
  //       color: Colors.white,
  //     ),
  //   );
  // }

  Widget _floatingButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: (){
        //Navigator.of(context).pushNamed(Routes.shoppingCartPage);
        Get.toNamed(Routes.shoppingCartPage);
        //_mainController.increment();
        //_mainController.increment2();
      },
      backgroundColor: LightColor.orange,
      shape: const CircleBorder(),
      child: Padding(
          padding: const EdgeInsets.all(2),
          child: Align(
            alignment: Alignment.center,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Icon(Icons.shopping_basket,
                    //color: Theme.of(context)
                    //.floatingActionButtonTheme
                    //.backgroundColor,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 22,
                    height: 22,
                    padding: const EdgeInsets.only(left: 2),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: LightColor.orange),
                      color: Colors.white,
                    ),
                    child:
                    
                    Obx(
                        () => TitleText(
                            text:"${_mainController.counter2}",
                            color: LightColor.orange,
                            fontSize: 12
                        )
                    ),

                    // GetX<MainController>(
                    //     init: _mainController,
                    //     builder: (MainController controller){
                    //       return TitleText(
                    //           text: "${_mainController.counter2}",
                    //           color: LightColor.orange,
                    //           fontSize: 12
                    //       );
                    //     }
                    // ),

                    // GetBuilder<MainController>(
                    //   init: _mainController,
                    //   builder: (MainController controller){
                    //     return TitleText(
                    //       text: "${controller.counter}",
                    //       color: LightColor.orange,
                    //       fontSize: 12
                    //     );
                    //   }
                    // ),
                  ),
                )
              ],
            ),
          )
      ),
    );
  }
}
