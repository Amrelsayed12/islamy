import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:islami_c15_friday/tabs/radio_tab/models/radio_model.dart';


class RadioService {
  Future<List<RadioModel>> fetchRadios() async {
    final response = await http.get(
      Uri.parse("https://mp3quran.net/api/v3/radios?language=en"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List radios = data['radios'];
      return radios.map((e) => RadioModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load radio data");
    }
  }
}
