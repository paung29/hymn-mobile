class Verse {
  final int verseNo;
  final List<LyricPair> lines;
  final String? timing;

  Verse({
    required this.verseNo,
    required this.lines,
    this.timing,
  });

  factory Verse.fromJson(Map<String, dynamic> json) => Verse(
  verseNo: json['verseNo'] is int
      ? json['verseNo']
      : int.tryParse('${json['verseNo']}') ?? 0,
  lines: (json['lines'] as List<dynamic>? ?? [])
      .map((e) => LyricPair.fromJson(e as Map<String, dynamic>))
      .toList(),
  timing: json['timing']?.toString(),
  );
}

class LyricPair {
  final String main;
  final String? harmony;

  LyricPair({
    required this.main,
    this.harmony,
  });

  factory LyricPair.fromJson(Map<String, dynamic> json) => LyricPair(
  main: json['main']?.toString() ?? '',
  harmony: json['harmony']?.toString(),
);
}