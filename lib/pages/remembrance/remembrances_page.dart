import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:islam_app/shared/clipboard.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:islam_app/components/card_morning_evening.dart';
import 'package:islam_app/constant/color.dart';
import 'package:islam_app/models/text_remembrances.dart';
import 'package:islam_app/shared/dark_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

/// One screen for the morning and evening adhkar. The two screens only differ
/// by title, list, starting counters and the audio file.
class RemembrancesPage extends StatefulWidget {
  const RemembrancesPage({
    super.key,
    required this.title,
    required this.items,
    required this.initialCounts,
    required this.audioStoragePath,
    required this.audioFileName,
    required this.downloadingMessage,
  });

  final String title;
  final List<TextRemembrancesModel> items;

  /// How many times each dhikr is repeated. Only the first
  /// `initialCounts.length` items are shown.
  final List<int> initialCounts;
  final String audioStoragePath;
  final String audioFileName;
  final String downloadingMessage;

  @override
  State<RemembrancesPage> createState() => _RemembrancesPageState();
}

class _RemembrancesPageState extends State<RemembrancesPage> {
  late final List<int> _counts = List.of(widget.initialCounts);

  // The audio is downloaded from Firebase Storage once, saved on the device,
  // and played from the local file afterwards.
  final player = AudioPlayer();
  bool isPlaying = false;
  String? audioPath;

  @override
  void initState() {
    super.initState();
    _loadAudio();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (isPlaying) {
      setState(() => isPlaying = false);
      player.pause();
    } else {
      setState(() => isPlaying = true);
      if (audioPath != null) {
        player.play(DeviceFileSource(audioPath!));
      }
    }
  }

  Future<void> _loadAudio() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final localFile = File('${dir.path}/${widget.audioFileName}');
      if (!await localFile.exists()) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.downloadingMessage,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        );
        await FirebaseStorage.instance
            .ref(widget.audioStoragePath)
            .writeToFile(localFile);
      }
      if (!mounted) return;
      setState(() => audioPath = localFile.path);
    } catch (e) {
      debugPrint('Could not load the audio: $e');
    }
  }

  Future<void> _copy(String text) async {
    await copyToClipboard(text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: kColorGreen,
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'تم النسخ',
              style: TextStyle(
                fontSize: 19,
                color: kColorBlackIcon,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final dark = themeProvider.isDarkModeEnabled;
    final textStyle = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: dark ? kColorWhite : Colors.black45,
    );
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            player.pause();
            Navigator.of(context).maybePop();
          },
          icon: const Icon(Icons.arrow_back, size: 30),
        ),
        centerTitle: true,
        title: Text(widget.title, style: TextStyle(color: kColorPurpleApp)),
        actions: [
          IconButton(
            key: const Key('remembrances-audio'),
            onPressed: _togglePlay,
            icon: Icon(
              isPlaying ? Icons.pause : Icons.play_arrow,
              color: dark ? kColorWhite : kColorBlack,
              size: 35,
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _counts.length,
        itemBuilder: (context, i) {
          final item = widget.items[i];
          final color = _counts[i] == 0 ? Colors.red : kColorAmber;
          return CardMorningEveningComponent(
            textNumberB: Text(item.repeat, style: textStyle),
            color: color,
            textNumber: Text(
              '${_counts[i]}',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
            onTapNumber: () {
              if (_counts[i] >= 1) setState(() => _counts[i]--);
            },
            text2: item.text2,
            text3: item.text3,
            repeatNumber: item.textNumber,
            copy: () => _copy(item.copy),
            share: () => SharePlus.instance.share(ShareParams(text: item.copy)),
          );
        },
      ),
    );
  }
}
