import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:quran/models/surah_model.dart';
import '../models/surah_list.dart';
class QuranPlayer extends StatelessWidget {
  const QuranPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[400],
      appBar: AppBar(backgroundColor: Colors.deepPurple, title: Text('Quran')),
      body: Quran(),
    );
  }
}

class Quran extends StatefulWidget {
  const Quran({super.key});

  @override
  State<Quran> createState() => _QuranState();
}

class _QuranState extends State<Quran> {
  final AudioPlayer player = AudioPlayer();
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
  Widget myMusic(String name, int number) {
    bool isCurrent = currentMusic == number;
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
  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: surahs.length,
        itemBuilder: (context,index){
          final surah = surahs [index];
          return myMusic(surah.name, surah.number);
        });

  }
}
