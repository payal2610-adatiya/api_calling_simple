import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController email= TextEditingController();
  TextEditingController pass= TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  Future loginUser() async
  {
    if(_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      isLoading=true;
    });
    var res= await http.post(
      Uri.parse("https://reqres.in/api/login"),
      body: {
        "email":email.text,
        "password": pass.text
      }
    );
    print(res.statusCode);
    print(res.body);
    setState(() {
      isLoading=false;
    });
   var data = jsonDecode(res.body);
   if(res.statusCode==200)
     {
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Successful")));
       Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
       print(data);
     }
   else
     {
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Fail")));
       print(data);
     }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(
        "Login with API calling"
      ),
      ),
      body: Padding(padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "Email",
                ),
                  validator: (value){
                    if(value!.isEmpty)
                    {
                      return "Please enter email";
                    }
                    if(!value.contains("@"))
                      {
                        return " Please enter valid email";
                      }
                    return null;
                  }
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: pass,
                obscureText: true,
                decoration: InputDecoration(
                    hintText: "Password"
                ),
                validator: (value){
                  if(value!.isEmpty)
                  {
                    return "Please enter password";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20,),
             isLoading
              ? CircularProgressIndicator()
                 : ElevatedButton(onPressed: loginUser, child:Text("Login"))
            ],
          ),
        ),


      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(
        "Home Page"
      ),),
      body: Center(
        child: Text("Home Page",style: TextStyle(color: Colors.blue,fontSize: 20),),
      ),
    );
  }
}
