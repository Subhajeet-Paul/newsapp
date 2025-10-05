// api key url is needed and paste here
import 'dart:convert';

import 'package:http/http.dart';

class Fetchnews {
  static fetchnews()async{
    Response response = await get(Uri.parse("api key url"));

    Map body_data = jsonDecode(response.body);
    return body_data;
  }
}