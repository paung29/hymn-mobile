import 'package:flutter/material.dart';
import 'package:hymn_song/components/app_bar.dart';
import 'package:hymn_song/components/custom_bottom_nav_bar.dart';
import 'package:hymn_song/model/responsive.dart';
import 'package:hymn_song/pages/menu_page.dart';
import 'package:hymn_song/pages/responsive_reading.dart';
import 'package:hymn_song/pages/search_page.dart';
import 'package:hymn_song/pages/songs_list_page.dart';
import 'package:hymn_song/utils/colors_data.dart';
import 'package:hymn_song/utils/secreen_size.dart';
import 'package:hymn_song/model/song.dart';
import 'package:hymn_song/fetch.dart';
import 'package:hymn_song/components/contents.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  int _currentSongIndex = 0;

  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return FutureBuilder<List<Object>>(
      future: Future.wait<Object>([
        loadSongs(),
        loadReadings(),
      ]),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text("Error: ${snapshot.error}")),
          );
        }
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: Text("No data")));
        }

        final songs = snapshot.data![0] as List<Song>;
        final readings = snapshot.data![1] as List<ResponsiveReading>;

        if (songs.isEmpty) {
          return const Scaffold(body: Center(child: Text("No songs found")));
        }

        final safeSongIndex = _currentSongIndex.clamp(0, songs.length - 1);
        final currentSong = songs[safeSongIndex];
        final currentSongTitle = "${currentSong.id} ${currentSong.title}";

        final pages = [
          Contents(songs: songs, currentSongIndex: safeSongIndex),
          ResponsiveReadingList(readings: readings),
        ];

        return Scaffold(
          backgroundColor: ColorsData.secondary_white,

          // ✅ Hide app bar on Responsive Reading (tab index 1)
          appBar: _selectedIndex == 1
              ? null
              : CustomAppBar(
                  songTitle: currentSongTitle,
                  onTitleTap: () => _openSongListScreen(context, songs),
                  onMenuTap: () => _openMenuPage(context, songs),
                  onSearchTap: () async {
                    final selectedIdx = await Navigator.push<int>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchPage(songs: songs),
                      ),
                    );

                    if (selectedIdx != null &&
                        selectedIdx != _currentSongIndex) {
                      setState(() {
                        _currentSongIndex = selectedIdx;
                        _selectedIndex = 0;
                      });
                    }
                  },
                  onCancelSearch: () {
                    setState(() {
                      _isSearching = false;
                      _searchController.clear();
                    });
                  },
                  searchController: _searchController,
                  onSearchChanged: (text) {
                    final query = text.trim().toLowerCase();

                    // Search by ID if number
                    final id = int.tryParse(query);
                    if (id != null) {
                      final idx = songs.indexWhere((s) => s.id == id);
                      if (idx != -1) {
                        setState(() {
                          _currentSongIndex = idx;
                          _selectedIndex = 0;
                        });
                      }
                      return;
                    }

                    // Optional: search by title (since your hint says "id or title")
                    final idx = songs.indexWhere(
                      (s) => s.title.toLowerCase().contains(query),
                    );
                    if (idx != -1) {
                      setState(() {
                        _currentSongIndex = idx;
                        _selectedIndex = 0;
                      });
                    }
                  },
                  isSearching: _isSearching,
                ),

          body: pages[_selectedIndex],

          bottomNavigationBar: CustomBottomNavBar(
            selectedIndex: _selectedIndex,
            onTabSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        );
      },
    );
  }

  void _openSongListScreen(BuildContext context, List<Song> songs) async {
    final safeSongIndex = _currentSongIndex.clamp(0, songs.length - 1);

    final picked = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) => SongListScreen(
          songs: songs,
          selectedId: songs[safeSongIndex].id,
          onSongSelected: (idx) => Navigator.pop(context, idx),
        ),
      ),
    );

    if (picked != null && picked != _currentSongIndex) {
      setState(() {
        _currentSongIndex = picked;
      });
    }
  }

  void _openMenuPage(BuildContext context, List<Song> songs) async {
    final songId = await Navigator.push<int>(
      context,
      MaterialPageRoute(builder: (context) => MenuPage(songs: songs)),
    );

    if (songId != null) {
      final idx = songs.indexWhere((s) => s.id == songId);
      if (idx != -1) {
        setState(() {
          _currentSongIndex = idx;
          _selectedIndex = 0;
        });
      }
    }
  }
}