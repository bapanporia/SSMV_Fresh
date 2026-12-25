class CollegePost {
  final int id;
  final String title;
  final String excerpt;
  final String link;
  final DateTime? date;

  const CollegePost({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.link,
    this.date,
  });

  factory CollegePost.fromJson(Map<String, dynamic> json) {
    String plainText(dynamic value) {
      if (value is Map<String, dynamic>) {
        final rendered = value['rendered'];
        if (rendered is String) {
          return rendered.replaceAll(RegExp(r'<[^>]*>'), ' ').replaceAll('&nbsp;', ' ').trim();
        }
      }
      return '';
    }

    return CollegePost(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: plainText(json['title']),
      excerpt: plainText(json['excerpt']),
      link: (json['link'] as String?) ?? 'https://ssmkeshpur.ac.in',
      date: DateTime.tryParse((json['date'] as String?) ?? ''),
    );
  }
}
