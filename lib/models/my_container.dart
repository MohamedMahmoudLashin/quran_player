import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class MyContainer extends StatefulWidget {
  const MyContainer({super.key});

  @override
  State<MyContainer> createState() => _MyContainerState();
}

class _MyContainerState extends State<MyContainer> {
  final AudioPlayer player = AudioPlayer();
  late String name;
  late int number;
  bool isPlaying = false;

  int currentMusic = -1;

  ////////////<<<This Function to Play the next surah>>>////////////
  void playNext(){
    int nextMusic = currentMusic+1;
    if(nextMusic > 5) {
      nextMusic = 1;
    }
    playMusic(nextMusic);
  }

  @override
  ////////////<<<This Function to initial a listener>>>////////////
  void initState(){
    super.initState();
    player.onPlayerComplete.listen((event){
      playNext();
    });
  }

  ////////////<<<<function to refactor the number>>>>/////////////
  String formatSurahNumber(int number){
    return number.toString().padLeft(3,'0');
  }

  /////////////<<<<<Function That play the quran>>>>>>>>>>/////////////
  void playMusic(int musicNumber) async {
    String surah = formatSurahNumber(musicNumber);
    String surahQuran = 'https://server11.mp3quran.net/yasser/$surah.mp3';
    if (currentMusic == musicNumber) {
      togglePauseResume();
      return;
    }
    await player.stop();
    //await player.play(AssetSource('music/music_$musicNumber.mp3'));
    await player.play(UrlSource(surahQuran));

    setState(() {
      currentMusic = musicNumber;
      isPlaying = true;
    });
  }

  /////////////<<<<<Function Responsible for play and pause>>>>>>>>>>/////////////
  void togglePauseResume() async {
    if (isPlaying) {
      await player.pause();
      setState(() {
        isPlaying = false;
      });
    } else {
      await player.resume();
      setState(() {
        isPlaying = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isCurrent = false;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        color: isCurrent ? Colors.deepPurple[300]:Colors.deepPurple[200],
      ),
      child: TextButton(
        onPressed: () {
          playMusic(number);
        },
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Icon(Icons.music_note, color:Colors.white70,size: 25,),
            ),
            SizedBox(width: 25),
            Text(
              name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    playMusic(number);
                  },
                  icon: Icon(
                    isCurrent && isPlaying
                        ? Icons.pause
                        :Icons.play_arrow,
                    color:Colors.white70,size: 25,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
