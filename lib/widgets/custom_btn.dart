import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/result_value_model.dart';
import '../model/calculator_model.dart';
import 'custom_text.dart';

class CustomBtn extends StatefulWidget {
  final bool isEqualBtn;
  final String value;
  final Color textColor;
  const CustomBtn({
    super.key,
    this.isEqualBtn = false,
    required this.value,
    this.textColor = Colors.black,
  });

  @override
  State<CustomBtn> createState() => _CustomBtnState();
}

class _CustomBtnState extends State<CustomBtn> {
  ValueNotifier<bool> isClicked = ValueNotifier(true);
  @override
  Widget build(BuildContext context) {
    final resultValue = Provider.of<ResultValueProvider>(
      context,
      listen: false,
    );
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTapDown: (_) {
        isClicked.value = false;

        if (widget.value == 'AC') {
          resultValue.detailView = '';
          resultValue.resultValue = '';
          return;
        }
        if (widget.value == '<-') {
          if (resultValue.detailView.isEmpty) {
            return;
          }
          resultValue.detailView = resultValue.detailView.substring(
            0,
            resultValue.detailView.length - 1,
          );
          return;
        }

        if (widget.value == '=') {
          String result = Calculate().calculate(value: resultValue.detailView);
          resultValue.resultValue = result;
          return;
        }

        resultValue.detailView =
            '${resultValue.detailView}${widget.value}';
      },
      onTapUp: (_) {
        Future.delayed(Duration(milliseconds: 200)).then((value) {
          isClicked.value = true;
        });
      },
      child: ValueListenableBuilder(
        valueListenable: isClicked,
        builder: (context, value, child) => AnimatedContainer(
          duration: Duration(milliseconds: 250),
          height: widget.isEqualBtn ? 180 : 80,
          width: 80,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.isEqualBtn
                ? colorScheme.primary
                : colorScheme.secondary,
            borderRadius: BorderRadius.circular(24),
            boxShadow: value ? unClick() : click(),
          ),
          child: CustomText(value: widget.value, color: widget.textColor),
        ),
      ),
    );
  }
}

List<BoxShadow> unClick() {
  return [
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
      offset: Offset(-3, -3),
    ),
  ];
}

List<BoxShadow> click() {
  return [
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
      offset: Offset(0, 0),
    ),
  ];
}
