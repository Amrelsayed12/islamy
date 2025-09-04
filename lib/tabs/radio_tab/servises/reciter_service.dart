import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:islami_c15_friday/tabs/radio_tab/models/reciter_model.dart';


class ReciterService {
  Future<List<ReciterModel>> fetchReciters() async {
    final response = await http.get(
      Uri.parse("https://www.mp3quran.net/api/v3/reciters?language=en"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List reciters = data['reciters'];
      return reciters.map((e) => ReciterModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load reciters data");
    }
  }
}
