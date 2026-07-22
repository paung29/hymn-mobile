class ResponsiveReading {
  final int id;
  final String name;
  final String title;
  final List<String> verse;

  ResponsiveReading({
    required this.id,
    required this.name,
    required this.title,
    required this.verse,
  });

  factory ResponsiveReading.fromJson(Map<String, dynamic> json) {
  return ResponsiveReading(
    id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
    name: json['name']?.toString() ?? '',
    title: json['title']?.toString() ?? '',
    verse: (json['verse'] as List<dynamic>? ?? [])
        .map((e) => e?.toString() ?? '')
        .toList(),
  );
}
}