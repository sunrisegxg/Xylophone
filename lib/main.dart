import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.purple,
    ];
    final soundFiles = [
      'sounds/1.wav',
      'sounds/2.wav',
      'sounds/3.wav',
      'sounds/4.wav',
      'sounds/5.wav',
      'sounds/6.wav',
      'sounds/7.wav',
    ];
    final AudioPlayer audioPlayer = AudioPlayer();
    Future<void> playSound(String file) async {
      await audioPlayer.play(AssetSource(file));
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Xylophone'),
          centerTitle: true,
          backgroundColor: Colors.amber,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(colors.length, (index) {
                return GestureDetector(
                  onTap: () => playSound(soundFiles[index]),
                  child: Container(
                    color: colors[index],
                    height: 100,
                    width: double.infinity,
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
