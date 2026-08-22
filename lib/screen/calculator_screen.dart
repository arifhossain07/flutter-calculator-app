import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/theme_model.dart';
import '../widgets/custom_btn.dart';
import '../widgets/custom_result_view.dart';
import '../widgets/custom_text.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          value: 'Calculator',
          color: colorScheme.tertiary,
          size: 22,
        ),
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) => IconButton(
              onPressed: () => themeProvider.toggleTheme(),
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(flex: 3, child: CustomResultView()),
            Expanded(
              flex: 7,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E1E21) : colorScheme.secondary.withValues(alpha: 0.5),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Row 2
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomBtn(value: 'AC', textColor: Colors.grey, btnColor: isDark ? const Color(0xFF2D2F33) : null),
                        CustomBtn(
                          value: 'back',
                          icon: Icon(Icons.backspace_outlined, color: Colors.grey, size: 24),
                          btnColor: isDark ? const Color(0xFF2D2F33) : null,
                        ),
                        CustomBtn(value: '/', textColor: colorScheme.primary, btnColor: isDark ? const Color(0xFF2D2F33) : null),
                        CustomBtn(value: 'X', textColor: colorScheme.primary, btnColor: isDark ? const Color(0xFF2D2F33) : null),
                      ],
                    ),
                    // Row 3
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomBtn(value: '7'),
                        CustomBtn(value: '8'),
                        CustomBtn(value: '9'),
                        CustomBtn(value: '-', textColor: colorScheme.primary, btnColor: isDark ? const Color(0xFF2D2F33) : null),
                      ],
                    ),
                    // Row 4
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomBtn(value: '4'),
                        CustomBtn(value: '5'),
                        CustomBtn(value: '6'),
                        CustomBtn(value: '+', textColor: colorScheme.primary, btnColor: isDark ? const Color(0xFF2D2F33) : null),
                      ],
                    ),
                    // Row 5 & 6 (Mixed layout)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Left 3 columns
                        Column(
                          children: [
                            Row(
                              children: [
                                CustomBtn(value: '1'),
                                const SizedBox(width: 15),
                                CustomBtn(value: '2'),
                                const SizedBox(width: 15),
                                CustomBtn(value: '3'),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                // Wide 0
                                CustomBtn(value: '0', width: 155),
                                const SizedBox(width: 15),
                                CustomBtn(value: '.'),
                              ],
                            ),
                          ],
                        ),
                        // Right column (Tall =)
                        CustomBtn(
                          value: '=',
                          isEqualBtn: true,
                          textColor: Colors.white,
                          btnColor: colorScheme.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
