import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchService {
  static const String apiKey =
      "eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImNjMTdiODFmNGZhMTQyNGFiYTUyZjZmODA5ZTMxODRjIiwiaCI6Im11cm11cjY0In0";

  // Search when user presses the search button
  Future<List<dynamic>> searchPlace(String text) async {
    if (text.isEmpty) return [];

    final url =
        "https://api.openrouteservice.org/geocode/search?api_key=$apiKey&text=$text";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["features"];
    }

    return [];
  }

  // Suggestions while typing
  Future<List<dynamic>> getSuggestions(String text) async {
    if (text.isEmpty) return [];

    final url =
        "https://api.openrouteservice.org/geocode/autocomplete?api_key=$apiKey&text=$text";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["features"];
    }

    return [];
  }
}