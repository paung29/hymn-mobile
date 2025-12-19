class Verse {
  final int verseNo;
  final List<String> lyrics;
  final String? timing;

  Verse({
    required this.verseNo,
    required this.lyrics,
    this.timing,
  });

  factory Verse.fromJson(Map<String, dynamic> json) => Verse(
        verseNo: json['verseNo'] as int,
        lyrics: List<String>.from(json['lyrics'] as List<dynamic>? ?? []),
        timing: json['timing'] as String?,
      );
}
