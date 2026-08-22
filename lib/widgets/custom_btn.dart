import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/result_value_model.dart';
import '../model/calculator_model.dart';
import 'custom_text.dart';

class CustomBtn extends StatefulWidget {
  final bool isEqualBtn;
  final bool isSmall;
  final String value;
  final Color? textColor;
  final Color? btnColor;
  final Widget? icon;
  final double? width;

  const CustomBtn({
    super.key,
    this.isEqualBtn = false,
    this.isSmall = false,
    required this.value,
    this.textColor,
    this.btnColor,
    this.icon,
    this.width,
  });

  @override
  State<CustomBtn> createState() => _CustomBtnState();
}

class _CustomBtnState extends State<CustomBtn> {
  ValueNotifier<bool> isClicked = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    final resultValue = Provider.of<ResultValueProvider>(context, listen: false);
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) {
        isClicked.value = false;
        _handleTap(resultValue);
      },
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 150)).then((value) {
          isClicked.value = true;
        });
      },
      onTapCancel: () => isClicked.value = true,
      child: ValueListenableBuilder(
        valueListenable: isClicked,
        builder: (context, value, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            height: widget.isEqualBtn ? 160 : (widget.isSmall ? 40 : 70),
            width: widget.width ?? (widget.isSmall ? 60 : 70),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: widget.btnColor ?? (widget.isEqualBtn ? colorScheme.primary : colorScheme.secondary),
              borderRadius: BorderRadius.circular(widget.isSmall ? 15 : 20),
              boxShadow: value ? _getUnclickShadow(isDark, widget.isEqualBtn) : [],
            ),
            child: widget.icon ??
                Padding(
                  padding: EdgeInsets.only(left: widget.width != null ? 30.0 : 0.0),
                  child: CustomText(
                    value: widget.value,
                    color: widget.textColor ?? colorScheme.tertiary,
                    size: widget.isSmall ? 16 : 24,
                  ),
                ),
          );
        },
      ),
    );
  }

  void _handleTap(ResultValueProvider resultValue) {
    if (widget.value == 'AC') {
      resultValue.detailView = '';
      resultValue.resultValue = '';
      return;
    }
    if (widget.value == '<-' || widget.value == 'back') {
      if (resultValue.detailView.isEmpty) return;
      resultValue.detailView = resultValue.detailView.substring(0, resultValue.detailView.length - 1);
      return;
    }

    if (widget.value == '=') {
      String result = Calculate().calculate(value: resultValue.detailView);
      resultValue.resultValue = result;
      return;
    }

    List<String> operators = ['+', '-', 'X', '/', '%', '*'];
    String val = widget.value == 'X' ? '*' : widget.value;

    if (operators.contains(val) || val == '.') {
      if (resultValue.detailView.isEmpty) {
        if (val == '.') resultValue.detailView = '0.';
        return;
      }
      String lastChar = resultValue.detailView.substring(resultValue.detailView.length - 1);
      if (operators.contains(lastChar) || lastChar == '.') {
        resultValue.detailView = resultValue.detailView.substring(0, resultValue.detailView.length - 1) + val;
        return;
      }
    }

    resultValue.detailView = '${resultValue.detailView}$val';
  }

  List<BoxShadow> _getUnclickShadow(bool isDark, bool isEqual) {
    if (isEqual) {
      return [
        BoxShadow(
          color: Colors.blue.withValues(alpha: 0.5),
          blurRadius: 10,
          offset: const Offset(0, 4),
        )
      ];
    }
    if (isDark) {
      return [
        const BoxShadow(
          color: Colors.black54,
          offset: Offset(4, 4),
          blurRadius: 8,
        ),
        BoxShadow(
          color: Colors.white.withValues(alpha: 0.05),
          offset: const Offset(-4, -4),
          blurRadius: 8,
        ),
      ];
    } else {
      return [
        const BoxShadow(
          color: Colors.black12,
          offset: Offset(4, 4),
          blurRadius: 8,
        ),
        const BoxShadow(
          color: Colors.white,
          offset: Offset(-4, -4),
          blurRadius: 8,
        ),
      ];
    }
  }
}
