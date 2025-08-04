// youtube_fullscreen_player.dart

import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeFullscreenPlayer extends StatefulWidget {
  final String youtubeUrl;

  const YoutubeFullscreenPlayer({super.key, required this.youtubeUrl});

  @override
  State<YoutubeFullscreenPlayer> createState() => _YoutubeFullscreenPlayerState();
}

class _YoutubeFullscreenPlayerState extends State<YoutubeFullscreenPlayer> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    final videoId = Uri.parse(widget.youtubeUrl).pathSegments.last;

    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        disableDragSeek: false,
        hideControls: false,
        hideThumbnail: false,
        controlsVisibleAtStart: true,
        forceHD: true,
        enableCaption: false,
        useHybridComposition: true,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black),
      body: Center(
        child: YoutubePlayer(
          controller: _controller,
          showVideoProgressIndicator: true,
          progressColors: const ProgressBarColors(
            playedColor: Colors.red,
            handleColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
