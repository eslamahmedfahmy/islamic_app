import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:islam_app/components/container_voice.dart';
import 'package:islam_app/constant/color.dart';
import 'package:islam_app/shared/dark_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

/// One audio list screen used for nasheeds, stories and ruqyah.
/// The files are downloaded from Firebase Storage once, saved on the device
/// and played from the local copy afterwards.
class AudioListPage extends StatefulWidget {
  const AudioListPage({
    super.key,
    required this.title,
    required this.storagePaths,
    required this.names,
    required this.localPrefix,
  });

  final String title;

  /// Paths in Firebase Storage, one per track.
  final List<String> storagePaths;

  /// Display name of each track.
  final List<String> names;

  /// Local file name prefix. Track i is saved as `<prefix>$i.mp3`.
  final String localPrefix;

  @override
  State<AudioListPage> createState() => _AudioListPageState();
}

class _AudioListPageState extends State<AudioListPage> {
  final AudioPlayer player = AudioPlayer();
  final List<StreamSubscription<dynamic>> _subs = [];

  late final List<String?> _localPaths = List.filled(
    widget.storagePaths.length,
    null,
  );
  int _playingIndex = -1;
  int _current = 0;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _subs.add(
      player.onDurationChanged.listen((d) {
        if (mounted) setState(() => _duration = d);
      }),
    );
    _subs.add(
      player.onPositionChanged.listen((p) {
        if (mounted) setState(() => _position = p);
      }),
    );
    _loadAudio();
  }

  @override
  void dispose() {
    for (final s in _subs) {
      s.cancel();
    }
    player.dispose();
    super.dispose();
  }

  Future<void> _loadAudio() async {
    try {
      final storage = FirebaseStorage.instance;
      final dir = await getApplicationDocumentsDirectory();
      for (var i = 0; i < widget.storagePaths.length; i++) {
        final localFile = File('${dir.path}/${widget.localPrefix}$i.mp3');
        if (!await localFile.exists()) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'يتم تحميل ${widget.names[i]}',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          );
          await storage
              .ref()
              .child(widget.storagePaths[i])
              .writeToFile(localFile);
        }
        if (!mounted) return;
        setState(() => _localPaths[i] = localFile.path);
      }
    } catch (e) {
      debugPrint('Audio download failed: $e');
    }
  }

  void _toggle(int index) {
    if (_playingIndex == index) {
      player.pause();
      setState(() => _playingIndex = -1);
    } else {
      final path = _localPaths[index];
      setState(() {
        _playingIndex = index;
        _current = index;
      });
      if (path != null) player.play(DeviceFileSource(path));
    }
  }

  void _seekBy(int seconds) {
    final target = _position + Duration(seconds: seconds);
    if (target < Duration.zero) {
      player.seek(Duration.zero);
    } else if (target > _duration) {
      player.stop();
      setState(() => _playingIndex = -1);
    } else {
      player.seek(target);
    }
  }

  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:'
        '${two(d.inSeconds.remainder(60))}';
  }

  @override
  Widget build(BuildContext context) {
    final dark = context.watch<ThemeProvider>().isDarkModeEnabled;
    final max = _duration.inSeconds.toDouble();
    final value = _position.inSeconds.toDouble().clamp(0.0, max);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 35),
        ),
        title: Text(
          widget.title,
          style: TextStyle(color: kColorPurpleApp, fontFamily: 'Cairo'),
        ),
      ),
      body: Column(
        children: [
          ContainerVoiceAndText(text: widget.names[_current]),
          Expanded(
            child: ListView.builder(
              itemCount: widget.names.length,
              itemBuilder: (context, index) {
                return Card(
                  color: dark ? kColorblue : const Color(0xffEDEDED),
                  child: ListTile(
                    onTap: () => _toggle(index),
                    title: Text(
                      widget.names[index],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    leading: IconButton(
                      onPressed: () => _toggle(index),
                      icon: Icon(
                        _playingIndex == index ? Icons.pause : Icons.play_arrow,
                        size: 45,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Slider(
              activeColor: dark
                  ? kColorblue
                  : kColor_page_songs_and_page_stories_and_quran_holy,
              value: value,
              max: max < 1 ? 1 : max,
              onChanged: (v) => player.seek(Duration(seconds: v.toInt())),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text(_format(_position)), Text(_format(_duration))],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () => _seekBy(-10),
                  icon: const Icon(Icons.skip_previous),
                  iconSize: 35,
                ),
                IconButton(
                  onPressed: () => _toggle(_current),
                  icon: Icon(
                    _playingIndex == _current ? Icons.pause : Icons.play_arrow,
                  ),
                  iconSize: 45,
                ),
                IconButton(
                  onPressed: () => _seekBy(10),
                  icon: const Icon(Icons.skip_next),
                  iconSize: 35,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
