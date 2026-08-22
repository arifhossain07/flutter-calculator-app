import 'package:day_night_themed_switch/day_night_themed_switch.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';import '../model/result_value_model.dart';
import '../model/theme_model.dart';


import '../utils/app_colors.dart';
import 'custom_text.dart';

class CustomResultView extends StatelessWidget {
  const CustomResultView({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 34.0),
          child: SizedBox(
            height: 60,
            child: Consumer<ThemeProvider>(
              builder: (context, themeProvider, child) => DayNightSwitch(
                value: themeProvider.currentTheme.brightness == Brightness.dark,
                onChanged: (changeTheme) {
                  themeProvider.toggleTheme();
                },
              ),
            ),
          ),
        ),
        Spacer(),
        Container(
          height: 200,
          width: MediaQuery.of(context).size.width,
          alignment: Alignment.centerRight,
          decoration: BoxDecoration(
            color: colorScheme.secondary,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 8,
                offset: Offset(-3, -3),
                blurStyle: BlurStyle.inner,
              ),
              BoxShadow(
                color: Colors.white,
                spreadRadius: -1,
                blurRadius: 5,
                offset: Offset(3, 3),
                blurStyle: BlurStyle.inner,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<ResultValueProvider>(
              builder: (context, resultValueProvider, child) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomText(
                    value: resultValueProvider.detailView,
                    color: colorScheme.tertiary,
                    size: 50,
                  ),
                  CustomText(
                    value: resultValueProvider.resultValue,
                    color: colorScheme.primary,
                    size: 35,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
