import 'package:flutter/material.dart';
import 'package:flutter_project/core/theme/light_color.dart';
import 'package:flutter_project/core/theme/theme.dart';
import 'package:flutter_project/core/widgets/custom_app_bar.dart';
import 'package:google_fonts/google_fonts.dart';

class Header extends StatelessWidget {
  const Header({Key? key, required this.headLine1, required this.headLine2}): super(key: key);

  final String headLine1;
  final String headLine2;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomAppBar(
          title: 'MainPage AppBar',
        ),
        _title(),
      ],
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
              headLine1,
              style: GoogleFonts.mulish().copyWith(
                fontSize: 27,
                fontWeight: FontWeight.w400, //ความหนา
                color: LightColor.titleTextColor,
              )
          ),
          Text(
            headLine2,
            style: GoogleFonts.mulish().copyWith(
              fontSize: 27,
              fontWeight: FontWeight.w700,
              color: LightColor.titleTextColor,
            ),),
        ],
      ),
    );
  }
}

