// Add this in pubspec.yaml under dependencies
// dependencies:
//   flutter:
//     sdk: flutter
//   video_player: ^2.7.0
//   chewie: ^1.7.0

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: VideoPlayerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {

  late VideoPlayerController videoController;
  ChewieController? chewieController;

  @override
  void initState() {
    super.initState();

    videoController = VideoPlayerController.network(
      "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
    );

    videoController.initialize().then((_) {
      setState(() {});
    });

    chewieController = ChewieController(
      videoPlayerController: videoController,
      autoPlay: false,
      looping: false,
      allowFullScreen: true,
    );
  }

  void seekForward() {
    final currentPosition = videoController.value.position;
    final newPosition = currentPosition + Duration(seconds: 10);
    videoController.seekTo(newPosition);
  }

  void seekBackward() {
    final currentPosition = videoController.value.position;
    final newPosition = currentPosition - Duration(seconds: 10);
    if (newPosition < Duration.zero) {
      videoController.seekTo(Duration.zero);
    } else {
      videoController.seekTo(newPosition);
    }
  }

  @override
  void dispose() {
    videoController.dispose();
    chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Video Player")),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: videoController.value.isInitialized
                  ? Chewie(controller: chewieController!)
                  : CircularProgressIndicator(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: seekBackward,
                  child: Text('Seek Backward'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: seekForward,
                  child: Text('Seek Forward'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}