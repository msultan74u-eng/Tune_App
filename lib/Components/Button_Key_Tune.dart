import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class ButtonKeyTune extends StatelessWidget {
  ButtonKeyTune({
    super.key,
    required this.itemColor,
    required this.itemSound,
  });

  final Color itemColor;
  final String itemSound;
  final AudioPlayer player = AudioPlayer();

  void playSound() async {
    await player.play(AssetSource(itemSound));
  }

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: playSound,
      child: Container(
        margin: const EdgeInsets.fromLTRB(8, 4, 8, 4),
        decoration: BoxDecoration(
          color: itemColor,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
