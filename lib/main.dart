import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Color Mixer',
      home: const ColorMixerPage(),
    );
  }
}

class ColorMixerPage extends StatefulWidget {
  const ColorMixerPage({super.key});

  @override
  State<ColorMixerPage> createState() => _ColorMixerPageState();
}

class _ColorMixerPageState extends State<ColorMixerPage> {
  double red = 100;
  double green = 100;
  double blue = 100;

  void updateColor({double? r, double? g, double? b}) {
    setState(() {
      if (r != null) red = r;
      if (g != null) green = g;
      if (b != null) blue = b;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Color Mixer"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ColorCircle(
              color: Color.fromRGBO(
                red.toInt(),
                green.toInt(),
                blue.toInt(),
                1,
              ),
            ),

            const SizedBox(height: 30),

            ColorValueChanger(
              red: red,
              green: green,
              blue: blue,
              onChanged: updateColor,
            ),
          ],
        ),
      ),
    );
  }
}