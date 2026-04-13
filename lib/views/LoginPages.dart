import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:manajemen_fe/controllers/AuthController.dart';
import 'package:manajemen_fe/views/RegisterPages.dart';
import 'package:manajemen_fe/widget/inputWidget.dart';

class LoginPages extends StatefulWidget {
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPagesState();
}

class _LoginPagesState extends State<LoginPages> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final Authcontroller _authenticationController = Get.put(Authcontroller());

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
               Text("Login Page" ,),
              const SizedBox(
                 height: 30,
                 ),
                  InputWidget(
                  hintText: 'Email',
                  obscureText: false,
                  controller: _emailController,
                 ),
            const SizedBox(height: 25,),
          
                 InputWidget(
                  hintText: 'Password',
                  obscureText: true,
                  controller: _passwordController,
                ),
          
                const SizedBox(height: 20,),
          
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 10)
                  ),
                  onPressed:()async{
                    await _authenticationController.login(
                      email :_emailController.text.trim(),
                      password :_passwordController.text.trim(),
                    );
                  }, 
                 child: Obx(() {
                          return _authenticationController.isLoading.value ?
                            Center(child: LoadingAnimationWidget.threeArchedCircle(color: Colors.white, size: 30)) 
                          : Text("Sign In", );
                    }
                  ),),
                  
                 SizedBox(height: 30,),
                 Text("Dont Have Account?"),
                 TextButton(onPressed: (){Get.to(()=>Registerpages());}, child: Text("Sign Up"))
            ],
          ),
        ),
      ),
    );
  }
}

