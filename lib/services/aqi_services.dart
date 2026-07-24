import 'dart:convert';
import 'package:http/http.dart' as http;

class AQIService {
  static const String token =
      "601a150bf642556abea02c9abf51763d04945072";

  Future<int?> getAQI(double lat, double lon) async {
    final url =
        "https://api.waqi.info/feed/geo:$lat;$lon/?token=$token";

    final response = await http.get(Uri.parse(url));

    print(response.body);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "ok") {
        return data["data"]["aqi"];
      }
    }

    return null;
  }
}