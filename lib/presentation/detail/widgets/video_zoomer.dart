import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

void showFullVideo(BuildContext context, String videoUrl) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => FullScreenVideoPlayer(videoUrl: videoUrl),
      fullscreenDialog: true,
    ),
  );
}

class FullScreenVideoPlayer extends StatefulWidget {
  final String videoUrl;

  const FullScreenVideoPlayer({super.key, required this.videoUrl});

  @override
  State<FullScreenVideoPlayer> createState() => _FullScreenVideoPlayerState();
}

class _FullScreenVideoPlayerState extends State<FullScreenVideoPlayer> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    // Force portrait by default
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() => _isInitialized = true);
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: _isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    VideoPlayer(_controller),

                    // Tap Overlay Play/Pause
                    Positioned.fill(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _controller.value.isPlaying
                                ? _controller.pause()
                                : _controller.play();
                          });
                        },
                        child: Container(
                          color: Colors.black26,
                          child: Center(
                            child: Icon(
                              _controller.value.isPlaying
                                  ? Icons.pause
                                  : Icons.play_arrow,
                              color: Colors.white,
                              size: 60,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // ⏪ Rewind
                    Positioned(
                      left: 20,
                      bottom: 40,
                      child: IconButton(
                        icon: const Icon(Icons.replay_10,
                            color: Colors.white, size: 32),
                        onPressed: () {
                          final pos = _controller.value.position;
                          _controller.seekTo(pos - const Duration(seconds: 10));
                        },
                      ),
                    ),

                    // ⏩ Forward
                    Positioned(
                      right: 20,
                      bottom: 40,
                      child: IconButton(
                        icon: const Icon(Icons.forward_10,
                            color: Colors.white, size: 32),
                        onPressed: () {
                          final pos = _controller.value.position;
                          _controller.seekTo(pos + const Duration(seconds: 10));
                        },
                      ),
                    ),

                    // 🔘 Progress Bar
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: VideoProgressIndicator(
                        _controller,
                        allowScrubbing: true,
                        colors: VideoProgressColors(
                          playedColor: Colors.red,
                          backgroundColor: Colors.grey,
                          bufferedColor: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : const CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
