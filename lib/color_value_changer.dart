import 'package:flutter/material.dart';

class ColorValueChanger extends StatelessWidget {
  final double red;
  final double green;
  final double blue;
  final Function({double? r, double? g, double? b}) onChanged;

  const ColorValueChanger({
    super.key,
    required this.red,
    required this.green,
    required this.blue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildSlider("Red", red, Colors.red, (value) {
          onChanged(r: value);
        }),

        buildSlider("Green", green, Colors.green, (value) {
          onChanged(g: value);
        }),

        buildSlider("Blue", blue, Colors.blue, (value) {
          onChanged(b: value);
        }),
      ],
    );
  }

  Widget buildSlider(
    String label,
    double value,
    Color activeColor,
    Function(double) onChange,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label: ${value.toInt()}",
          style: const TextStyle(fontSize: 16),
        ),
        Slider(
          value: value,
          min: 0,
          max: 255,
          divisions: 255,
          activeColor: activeColor,
          onChanged: onChange,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}