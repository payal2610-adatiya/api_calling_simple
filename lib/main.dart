import 'dart:convert';

import 'package:api_calling_simple/login_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  List data=[];
  Future fetchData() async
  {
    final response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));
    if(response.statusCode==200)
      {
        setState(() {
          data=jsonDecode(response.body);
        });
      }
  }
  @override
  void initState() {
    // TODO: implement initState
    fetchData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("API Calling Example"),),
      body:ListView.builder(itemBuilder: (context,index){
        return Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Colors.black,
              child: Icon(Icons.person_3_sharp,color: Colors.white,),
              ),
          title: Text(data[index]['title'],style: TextStyle(color: Colors.blue),),
          subtitle: Text(data[index]['body'],style: TextStyle(color: Colors.pink)),
              trailing: Icon( Icons.keyboard_arrow_right),
        )
        );
      }) ,
    );
  }
}

