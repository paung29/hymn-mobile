import 'package:flutter/material.dart';
import 'package:hymn_song/data_save.dart';
import 'package:hymn_song/model/song.dart';
import 'package:hymn_song/utils/secreen_size.dart';

class Contents extends StatefulWidget {
  final List<Song> songs;
  final int currentSongIndex;

  const Contents({
    super.key,
    required this.songs,
    required this.currentSongIndex,
  });

  @override
  State<Contents> createState() => _ContentsState();
}

class _ContentsState extends State<Contents> {
  double _fontScale = 1.0;
  double _baseFontScale = 1.0;
  static const double _minScale = 0.6;
  static const double _maxScale = 2.2;

  bool _isScaling = false;
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _loadBookmarkState();
    _saveToHistory();
  }

  @override
  void didUpdateWidget(covariant Contents oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentSongIndex != widget.currentSongIndex) {
      _loadBookmarkState();
      _saveToHistory();
    }
  }

  Future<void> _loadBookmarkState() async {
    final bookmarks = await SongStorage.loadBookmarks();
    final idx = widget.currentSongIndex.clamp(0, widget.songs.length - 1);
    final songId = widget.songs[idx].id;

    if (!mounted) return;
    setState(() {
      _isBookmarked = bookmarks.contains(songId);
    });
  }

  Future<void> _toggleBookmark() async {
    final idx = widget.currentSongIndex.clamp(0, widget.songs.length - 1);
    final songId = widget.songs[idx].id;

    await SongStorage.toggleBookmark(songId);
    await _loadBookmarkState();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isBookmarked ? "Bookmarked!" : "Bookmark removed"),
      ),
    );
  }

  Future<void> _saveToHistory() async {
    final idx = widget.currentSongIndex.clamp(0, widget.songs.length - 1);
    final songId = widget.songs[idx].id;
    await SongStorage.addSongToHistory(songId);
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final idx = widget.currentSongIndex.clamp(0, widget.songs.length - 1);
    final song = widget.songs[idx];

    final verseNumStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize:
          SizeConfig.fontSize(SizeConfig.isTabletDevice ? 24 : 18) * _fontScale,
      fontFamily: 'GasoekOne',
    );

    final verseTextStyle = TextStyle(
      fontSize:
          SizeConfig.fontSize(SizeConfig.isTabletDevice ? 20 : 15) * _fontScale,
      height: 1.5,
      fontFamily: 'GasoekOne',
    );

    final timingStyle = verseTextStyle.copyWith(
      fontStyle: FontStyle.italic,
      color: Colors.grey[700],
      fontSize: verseTextStyle.fontSize! - 1,
    );

    const bottomNavHeight = 60.0;

    return SizedBox.expand(
      child: Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque, // ✅ capture pinch anywhere
            onScaleStart: (_) {
              setState(() {
                _isScaling = true;
                _baseFontScale = _fontScale; // ✅ reset baseline every gesture
              });
            },
            onScaleUpdate: (details) {
              // ✅ Let Flutter handle scale; it already means “pinch”
              final next = (_baseFontScale * details.scale)
                  .clamp(_minScale, _maxScale);

              if (next != _fontScale) {
                setState(() => _fontScale = next);
              }
            },
            onScaleEnd: (_) {
              setState(() => _isScaling = false);
            },
            child: SingleChildScrollView(
              // ✅ stop scroll while pinching so it won't fight your gesture
              physics: _isScaling
                  ? const NeverScrollableScrollPhysics()
                  : const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.fontSize(20),
                  vertical: SizeConfig.fontSize(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Text(
                            song.title,
                            style: verseNumStyle.copyWith(
                              fontSize: verseNumStyle.fontSize! + 2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (song.subtitle != null &&
                              song.subtitle!.trim().isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 6, bottom: 16),
                              child: Text(
                                song.subtitle!,
                                style: verseTextStyle.copyWith(
                                  fontSize: verseTextStyle.fontSize! - 2,
                                  fontWeight: FontWeight.w400,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                        ],
                      ),
                    ),

                    for (final verse in song.verses) ...[
                      Text("V${verse.verseNo}", style: verseNumStyle),
                      SizedBox(height: SizeConfig.fontSize(8) * _fontScale),

                      for (final line in verse.lines)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(line.main, style: verseTextStyle),
                              if (line.harmony != null && line.harmony!.trim().isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(left: 20, top: 2),
                                  child: Text(
                                    line.harmony!,
                                    style: verseTextStyle.copyWith(
                                      fontSize: verseTextStyle.fontSize! - 1,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                      if (verse.timing != null && verse.timing!.trim().isNotEmpty)
                        Padding(
                           padding: const EdgeInsets.only(top: 6, left: 12),
                          child: Text(verse.timing!, style: timingStyle),
                        ),

                      SizedBox(height: SizeConfig.fontSize(26) * _fontScale),
                    ],
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            right: 24,
            bottom: bottomNavHeight + 20,
            child: FloatingActionButton(
              heroTag: "bookmarkBtn",
              mini: true,
              onPressed: _toggleBookmark,
              backgroundColor: Colors.white,
              child: Icon(
                _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: Colors.deepPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }
}