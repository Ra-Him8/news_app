import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/app_theme.dart';

class HomeDrawer extends StatelessWidget {
  VoidCallback onGoToHomeClicked;

  HomeDrawer({required this.onGoToHomeClicked});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      color: AppTheme.black,
      width: MediaQuery.sizeOf(context).width * 0.7,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            color: AppTheme.white,
            height: MediaQuery.sizeOf(context).height * 0.2,
            child: Text(
              "News App",
              style: textTheme.titleLarge!.copyWith(
                color: AppTheme.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {
                onGoToHomeClicked();
                Navigator.of(context).pop();
              },
              child: Row(
                children: [
                  SvgPicture.asset("assets/icons/home.svg"),
                  SizedBox(width: 8),
                  Text("Go To Home", style: textTheme.labelLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
