import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/college_post.dart';

class CollegeApi {
  static const String baseUrl = 'https://ssmkeshpur.ac.in';

  static Future<List<CollegePost>> fetchNotices() async {
    final uri = Uri.parse('$baseUrl/wp-json/wp/v2/posts?per_page=20&_fields=id,date,link,title,excerpt');
    final response = await http.get(uri, headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('Notice server returned ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! List) throw const FormatException('Unexpected notice response');
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(CollegePost.fromJson)
        .toList();
  }
}
