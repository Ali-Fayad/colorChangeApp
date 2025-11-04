import 'package:flutter/material.dart';

void main() {
  runApp(const ColorChangerApp());
}

class ColorChangerApp extends StatefulWidget {
  const ColorChangerApp({super.key});

  @override
  State<ColorChangerApp> createState() => _ColorChangerAppState();
}

class _ColorChangerAppState extends State<ColorChangerApp>
{
  final List<Color> _colors = [

    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.amber,
    Colors.cyan,
    Colors.indigo,
    Colors.lime,
    Colors.pink,
    Colors.yellow,
    Colors.brown,
    Colors.grey,
    Colors.deepOrange,
    Colors.deepPurple,
    Colors.lightBlue,
    Colors.lightGreen,
    Colors.blueGrey,
  ];

  int _colorIndex = 0;
  int _directionIndex = 0;

  Color get _currentColor => _colors[_colorIndex];

  final List<Map<String, Alignment>> _directions = [
    {'begin': Alignment.topCenter, 'end': Alignment.bottomCenter},
    {'begin': Alignment.centerLeft, 'end': Alignment.centerRight},
    {'begin': Alignment.topLeft, 'end': Alignment.bottomRight},
    {'begin': Alignment.topRight, 'end': Alignment.bottomLeft},
  ];

  void _changeColor() {
    setState(() {
      _colorIndex = (_colorIndex + 1) % _colors.length;
    });
  }

  void _changeDirection() {
    setState(() {
      _directionIndex = (_directionIndex + 1) % _directions.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Changer',
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _currentColor.withOpacity(0.9),
                _currentColor.withOpacity(0.2),
              ],
              begin: _directions[_directionIndex]['begin']!,
              end: _directions[_directionIndex]['end']!,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Color Changer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'R: ${_currentColor.red}   G: ${_currentColor.green}   B: ${_currentColor.blue}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _changeColor,
                  child: const Text('Change Color'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _changeDirection,
                  child: const Text('Change Direction'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
