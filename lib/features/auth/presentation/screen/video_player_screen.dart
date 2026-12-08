import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class PlayVideoFromYoutube extends StatefulWidget {
  final String yt_link;

  const PlayVideoFromYoutube(
      this.yt_link, {
        Key? key,
      }) : super(key: key);

  @override
  State<PlayVideoFromYoutube> createState() =>
      _PlayVideoFromYoutubeState();
}

class _PlayVideoFromYoutubeState
    extends State<PlayVideoFromYoutube> {

  YoutubePlayerController? _ytController;
  String? _videoId;
  int _lastErrorCode = 0;

  @override
  void initState() {
    super.initState();

    final rawLink = widget.yt_link.trim();

    _videoId = RegExp(r'^[a-zA-Z0-9_-]{11}$')
        .hasMatch(rawLink)
        ? rawLink
        : YoutubePlayer.convertUrlToId(rawLink);

    debugPrint('========== UMTC YOUTUBE DEBUG ==========');
    debugPrint('Original Link: $rawLink');
    debugPrint('Video ID: $_videoId');

    if (_videoId == null ||
        !RegExp(r'^[a-zA-Z0-9_-]{11}$')
            .hasMatch(_videoId!)) {
      debugPrint('Invalid YouTube video ID');
      _videoId = null;
      return;
    }

    _ytController = YoutubePlayerController(
      initialVideoId: _videoId!,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        forceHD: false,
        enableCaption: true,
        controlsVisibleAtStart: true,
        hideControls: false,
        loop: false,
        isLive: false,
        disableDragSeek: false,
      ),
    );

    _ytController!.addListener(_playerListener);
  }

  void _playerListener() {
    final controller = _ytController;

    if (controller == null) return;

    final value = controller.value;

    if (value.errorCode != _lastErrorCode) {
      _lastErrorCode = value.errorCode;

      if (value.hasError) {
        debugPrint('========== UMTC YOUTUBE ERROR ==========');
        debugPrint('Video ID: $_videoId');
        debugPrint('Error Code: ${value.errorCode}');
        debugPrint('Player State: ${value.playerState}');
        debugPrint('Position: ${value.position}');
        debugPrint('========================================');
      }
    }
  }

  @override
  void dispose() {
    _ytController?.removeListener(_playerListener);
    _ytController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _ytController;

    if (controller == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Invalid YouTube video link',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: controller,
        showVideoProgressIndicator: true,
        progressColors: const ProgressBarColors(
          playedColor: Colors.red,
          handleColor: Colors.redAccent,
        ),
        onReady: () {
          debugPrint('UMTC YouTube player ready');
        },
        onEnded: (metadata) {
          debugPrint('Video playback completed');
        },
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Stack(
              children: [
                Center(child: player),
                Positioned(
                  top: 16,
                  left: 16,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}