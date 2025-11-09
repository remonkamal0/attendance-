import 'package:flutter/material.dart';

class SimpleBarChart extends StatelessWidget {
  final List<double> values; // 0..maxValue
  final double maxValue;
  final int? highlightIndex;
  final Color barColor;
  final Color highlightColor;
  final double height;
  final double rounded;
  final double spacing;
  final double backgroundBarOpacity;

  const SimpleBarChart({
    super.key,
    required this.values,
    required this.maxValue,
    this.highlightIndex,
    required this.barColor,
    required this.highlightColor,
    this.height = 140,
    this.rounded = 12,
    this.spacing = 10,
    this.backgroundBarOpacity = .1,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: LayoutBuilder(builder: (context, c) {
        final barWidth = (c.maxWidth - spacing * (values.length - 1)) / values.length;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (int i = 0; i < values.length; i++) ...[
              Expanded(
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: height,
                        decoration: BoxDecoration(
                          color: barColor.withOpacity(backgroundBarOpacity),
                          borderRadius: BorderRadius.circular(rounded),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOutCubic,
                        height: (values[i] / maxValue) * height,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          color: (highlightIndex == i) ? highlightColor : barColor,
                          borderRadius: BorderRadius.circular(rounded),
                        ),
                        width: barWidth * .78,
                      ),
                    ),
                  ],
                ),
              ),
              if (i != values.length - 1) SizedBox(width: spacing),
            ]
          ],
        );
      }),
    );
  }
}
