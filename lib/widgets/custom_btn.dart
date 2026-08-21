import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'custom_text.dart';

class CustomBtn extends StatefulWidget {
  const CustomBtn({super.key});

  @override
  State<CustomBtn> createState() => _CustomBtnState();
}

class _CustomBtnState extends State<CustomBtn> {
  ValueNotifier<bool> isClicked = ValueNotifier(true);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        isClicked.value = false;
      },
      onTapUp: (_) {
        Future.delayed(Duration(milliseconds: 200)).then((value) {
          isClicked.value = true;
        });
      },
      child: ValueListenableBuilder(
        valueListenable: isClicked,
        builder: (context, value, child) =>AnimatedContainer(
          duration: Duration(milliseconds: 250),
          height: 80,
          width: 80,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.greyWhite,
            borderRadius: BorderRadius.circular(24),
            boxShadow: value ? unClick() : click(),
          ),
          child: CustomText(value: '12',color:AppColors.black,),
        ),
      ),
    );
  }
}

List<BoxShadow> unClick() {
  return[
    BoxShadow(
      color: Colors.black26,
      spreadRadius: 1,
      blurRadius: 5,
      offset: Offset(3, 3),
    ),
    BoxShadow(
      color: Colors.white30,
      spreadRadius: 1,
      blurRadius: 5,
      offset: Offset(-3,-3),
    ),
  ];

}

List<BoxShadow> click() {
  return[
    BoxShadow(
      color: Colors.black26,
      spreadRadius: 0,
      blurRadius: 0,
      offset: Offset(0, 0),
    ),
    BoxShadow(
      color: Colors.white30,
      spreadRadius: 0,
      blurRadius: 0,
      offset: Offset(0,0),
    ),
  ];
}
