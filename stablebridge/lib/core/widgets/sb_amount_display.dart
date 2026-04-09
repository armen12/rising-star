import 'package:flutter/material.dart';

class SBAmountDisplay extends StatelessWidget {
  const SBAmountDisplay({
    required this.amount,
    super.key,
    this.fontSize = 40,
    this.currencySymbol = r'$',
  });

  final String amount;
  final double fontSize;
  final String currencySymbol;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$currencySymbol$amount',
      style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
    );
  }
}
