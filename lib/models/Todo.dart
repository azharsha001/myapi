import 'Todos.dart';
import 'dart:convert';

Todo todoFromJson(String str) => Todo.fromJson(json.decode(str));
String todoToJson(Todo data) => json.encode(data.toJson());
class Todo {
  Todo({
      this.todos, 
      this.total, 
      this.skip, 
      this.limit,});

  Todo.fromJson(dynamic json) {
    if (json['todos'] != null) {
      todos = [];
      json['todos'].forEach((v) {
        todos?.add(Todos.fromJson(v));
      });
    }
    total = json['total'];
    skip = json['skip'];
    limit = json['limit'];
  }
  List<Todos>? todos;
  num? total;
  num? skip;
  num? limit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (todos != null) {
      map['todos'] = todos?.map((v) => v.toJson()).toList();
    }
    map['total'] = total;
    map['skip'] = skip;
    map['limit'] = limit;
    return map;
  }

}