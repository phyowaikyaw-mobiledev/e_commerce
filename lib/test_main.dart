import 'dart:convert';

import 'package:flutter_tutorial/person.dart' as human;
import 'package:http/http.dart' as http;

void main() {
  fetchMovieList();
}

void fetchMovieList() async {
  var response = await http.get(
    Uri.https("imdb236.p.rapidapi.com", '/api/imdb/top250-movies'),
    headers: {
      "x-rapidapi-host": "imdb236.p.rapidapi.com",
      "x-rapidapi-key": "26540c34b8msh4d36c316af792acp1dd059jsna3e09db7c7aa",
    },
  );

  List<dynamic> result = jsonDecode(response.body);
  print(result.runtimeType);
  //List<dynamic> to List<Map<String, dynamic>>
  List<Map<String, dynamic>> data = result.map((dynamic i) => i as Map<String, dynamic>).toList();
  print(data);
}
