import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpHelper{
  static Future<dynamic> fetchData() async{
    //final url = Uri.parse('https://dummyjson.com/recipes');
    final url = Uri.parse('https://dummyjson.com/users');
    var response = await http.get(url);
    Map body = jsonDecode(response.body);
    /*
    List recipes = body['recipes'];
    List recipeInstructions = recipes[19]['instructions'];
    return recipeInstructions.join('\n');
    */
    List users = body['users'];
    return users;
  }
}