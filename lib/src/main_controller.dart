import 'package:get/get.dart';

class MainController extends GetxController{
  var counter = 0;
  var counter2 = 0.obs;

  increment(){
    counter++;

    print(counter);
    update();
  }

  increment2(){
    counter2++;
    print(counter);
  }
}
