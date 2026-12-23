import 'package:flutter/material.dart';
import 'package:flutter_project/core/theme/theme.dart';
import 'package:flutter_project/core/theme/light_color.dart';
import 'package:flutter_project/core/widgets/extentions.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context){
    return Padding(
        padding: AppTheme.padding,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween, //ลักษณะการวาง
        children: [
          _icon(context, Icons.sort, color: Colors.black54),
          ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(13)),
              child: Image.asset('assets/user.png',
                width: 44,
                height: 44,
                fit: BoxFit.cover,
              )
          ),
        ]
      )
    );
  }

  Widget _icon(BuildContext context, IconData icon,
      {Color color = LightColor.iconColor}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(13)),
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: AppTheme.shadow),
      child: Icon(
        icon,
        color: color,
      ),
    ).ripple(() {}, borderRadius: const BorderRadius.all(Radius.circular(13)));
  }
}