// import 'dart:convert';
//
// import 'package:http/http.dart' as http;
// import 'package:myapi/models/Products.dart';
// import 'package:myapi/models/RespProductsAll.dart';
// class ApiService{
//   final String baseurl="https://dummyjson.com";
//
//   Future<List<Products>?> fetchProducts() async {
//     //convert url into Uri using uri,parse with end point
//     Uri url=Uri.parse("$baseurl/products");
//
//     try{
//       //retrieve response from url using http.get()
//       final response=await http.get(url,headers: null);
//       //check  whether response is success or not
//       if(response.statusCode==200){
//         //convert response.body(String) to json using jsonDecode()
//         var json=jsonDecode(response.body);
//         //creating objects of RespProductsAll from json
//         var resp=RespProductsAll.fromJson(json);
//         //return products list using object
//         return resp.products;
//       }
//     }catch(e){
//       print("error::$e");
//     }
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapi/models/Todo.dart';

import '../models/Products.dart';
import '../models/RespProductsAll.dart';
import '../models/Todos.dart';



class ApiService {
  final String baseUrl = "https://dummyjson.com";

  Future<List<Products>?> fetchProducts() async {
    Uri url = Uri.parse("$baseUrl/products");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var resp = RespProductsAll.fromJson(json);
        return resp.products;
      } else {
        print("Failed to load products: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching products: $e");
    }
    return null;
  }

  Future<List<Todos>?> fetchTodos() async {
    Uri url = Uri.parse("$baseUrl/todos");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var resp = Todo.fromJson(json);
        return resp.todos;
      } else {
        print("Failed to load todos: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching todos: $e");
    }
    return null;
  }
}