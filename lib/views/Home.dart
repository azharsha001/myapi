// import 'package:flutter/material.dart';
// import 'package:myapi/services/apiservice.dart';
//
// import '../models/Products.dart';
//
// class Home extends StatefulWidget {
//   const Home({super.key});
//
//   @override
//   State<Home> createState() => _HomeState();
// }
//
// class _HomeState extends State<Home> {
//   ApiService apiService=ApiService();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FutureBuilder(future: apiService.fetchProducts(),
//         builder: (BuildContext context, AsyncSnapshot<List<Products>?> snapshot) {
//         if(snapshot.hasData){
//           return ListView.builder(itemCount: snapshot.data!.length,
//             itemBuilder: (BuildContext context, int index) {
//             var product=snapshot.data![index];
//             return ListTile(
//               leading: CircleAvatar(backgroundImage: NetworkImage("${product.thumbnail}"),),
//               title: Text("${product.title}"),
//               subtitle: Text("${product.description}"),
//             );
//             },
//           );
//         }
//         else if(snapshot.hasError){
//           return Center(child: Text("${snapshot.data}"),);
//         }
//         else{
//           return Center(child: CircularProgressIndicator(),);
//         }
//         }),
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../models/Products.dart';
import '../models/Todos.dart';
import '../services/apiservice.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: Future.wait([
          apiService.fetchProducts(),
          apiService.fetchTodos(),
        ]),
        builder: (BuildContext context, AsyncSnapshot<List<dynamic>> snapshot) {
          if (snapshot.hasData) {
            var products = snapshot.data![0] as List<Products>?;
            var todos = snapshot.data![1] as List<Todos>?;

            return ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Products",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                ...products!.map(
                  (product) => ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage("${product.thumbnail}"),
                    ),
                    title: Text("${product.title}"),
                    subtitle: Text("${product.description}"),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Todos",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                ...todos!.map(
                  (todo) => ListTile(
                    leading: Icon(
                      todo.completed == true
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      color: todo.completed == true
                          ? Colors.green
                          : Colors.grey,
                    ),
                    title: Text("${todo.todo}"),
                    subtitle: Text("User ID: ${todo.userId}"),
                    trailing: Text(
                      todo.completed == true ? "Done" : "Pending",
                      style: TextStyle(
                        color: todo.completed == true
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("${snapshot.error}"));
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
