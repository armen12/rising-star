import 'package:flutter/material.dart';

class SBAmountDisplay extends StatelessWidget {
  const SBAmountDisplay({
    super.key,
    required this.amount,
    this.fontSize = 40,
    this.currencySymbol = '\$',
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
