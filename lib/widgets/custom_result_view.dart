import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/result_value_model.dart';
import 'custom_text.dart';

class CustomResultView extends StatelessWidget {
  const CustomResultView({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Consumer<ResultValueProvider>(
        builder: (context, resultValueProvider, child) => Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: CustomText(
                value: resultValueProvider.detailView,
                color: colorScheme.tertiary.withValues(alpha: 0.7),
                size: 28,
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: CustomText(
                value: resultValueProvider.resultValue,
                color: colorScheme.tertiary,
                size: 48,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
