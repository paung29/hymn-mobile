import 'package:hymn_song/model/verse.dart';

class Song {
  final int id;
  final String title;
  final String? subtitle;
  final String? key;      // "C Major"
  final String? meter;    // "6.6.6"
  final List<Verse> verses;

  Song({
    required this.id,
    required this.title,
    this.subtitle,
    this.key,
    this.meter,
    required this.verses,
  });

  factory Song.fromJson(Map<String, dynamic> json) => Song(
  id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
  title: json['title']?.toString() ?? '',
  subtitle: json['subtitle']?.toString(),
  key: json['key']?.toString(),
  meter: json['meter']?.toString(),
  verses: (json['verses'] as List<dynamic>? ?? [])
      .map((v) => Verse.fromJson(v as Map<String, dynamic>))
      .toList(),
);

  /// If your file is a JSON array: [ {song1}, {song2} ]
  static List<Song> listFromJson(dynamic data) {
    if (data is List) {
      return data
          .map((e) => Song.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return [];
  }
}