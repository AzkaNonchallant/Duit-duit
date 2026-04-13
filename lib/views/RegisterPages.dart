import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:manajemen_fe/controllers/AuthController.dart';
import 'package:manajemen_fe/views/LoginPages.dart';
import 'package:manajemen_fe/widget/inputWidget.dart';
import 'package:get/get.dart';

class Registerpages extends StatefulWidget {
  const Registerpages({super.key});

  @override
  State<Registerpages> createState() => _RegisterpagesState();
}

class _RegisterpagesState extends State<Registerpages> {

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final Authcontroller _authenticationController = Get.put(Authcontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Register Pages', style: TextStyle(fontSize: 30),),
          
              SizedBox(height: 20,),
          
              InputWidget(
                hintText: "Username",
                controller: _usernameController,
                obscureText: false,
              ),
          
              SizedBox(height: 10,),
          
              InputWidget(
                hintText: "Email",
                controller: _emailController,
                obscureText: false,
              ),
          
              SizedBox(height: 10,),
          
              InputWidget(
                hintText: "Password",
                controller: _passwordController,
                obscureText: true,
              ),
        
              SizedBox(height: 20,),
          
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.black,elevation: 0,padding: EdgeInsets.symmetric(horizontal: 50, vertical: 10) ),onPressed: () async{
                await _authenticationController.register(
                  username: _usernameController.text.trim(),
                  email: _emailController.text.trim(),
                  password: _passwordController.text.trim(),
                );
               }, child: Obx(() {
                              return _authenticationController.isLoading.value ?
                                Center(child: LoadingAnimationWidget.threeArchedCircle(color: Colors.white, size: 30)) 
                              : Text("Sign Up", );
                        }
                      ),),

                      SizedBox(height: 20,),

                  Text("Already Have an Account?"),
                  TextButton(onPressed: (){Get.to(()=>LoginPages());}, child: Text("Sign In"))
            ],
          ),
        ),
      ),
    );
  }
}