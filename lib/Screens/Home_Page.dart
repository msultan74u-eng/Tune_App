import 'package:flutter/material.dart';

import '../Components/Button_Key_Tune.dart';
import '../modules/Colors_Item.dart';
import '../modules/Sound_Item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorList = ColorItem.colorItem;
    final soundList = SoundItem.soundItem;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Tunes', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      body: Column(
        children: List.generate(colorList.length, (index) {
          return Expanded(
            child: ButtonKeyTune(
              itemColor: colorList[index],
              itemSound: soundList[index],
            ),
          );
        }),
      ),
    );
  }
}
