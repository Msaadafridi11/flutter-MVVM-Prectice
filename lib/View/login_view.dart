import 'package:flutter/material.dart';
import 'package:flutter_mvvm/Resourcess/component/round_button.dart';
import 'package:flutter_mvvm/Utils/ulits.dart';
import 'package:flutter_mvvm/View_Model/auth_view_model.dart';
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {

  ValueNotifier<bool> _obscurePassword = ValueNotifier<bool>(true);

  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController= TextEditingController();

  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
    _obscurePassword.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();

  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final height = MediaQuery.of(context).size.height * 1;
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Login View')),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            focusNode: emailFocusNode,
            decoration: InputDecoration(
              labelText: 'email',
              prefixIcon: Icon(Icons.attach_email),
            ),
            onFieldSubmitted: (value) {
              // FocusScope.of(context).requestFocus(passwordFocusNode);
              Utils.fieldFocusChange(context, emailFocusNode, passwordFocusNode);
            },
          ),

          ValueListenableBuilder(valueListenable: _obscurePassword,
              builder: (context, value, child) {
                return TextFormField(
                  controller: _passwordController,
                  focusNode: passwordFocusNode,
                  obscureText: _obscurePassword.value,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(
                    labelText: 'password',
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: InkWell(
                      onTap: () {
                        _obscurePassword.value = !_obscurePassword.value;
                      },
                        child: Icon(
                           _obscurePassword.value? Icons.visibility_off:
                               Icons.visibility,
                        )),
                  )
                );

              },),

         SizedBox(height: height * .085,),

          RoundButton(title: 'Login Screen',
            loading: authViewModel.loading,
            onPress: () {
            if(_emailController.text.isEmpty){
            Utils.flushBarErrorMessage('please enter email', context);
            }else if(_passwordController.text.isEmpty){
              Utils.flushBarErrorMessage('please enter password', context);
            }else if(_passwordController.text.length < 6){
              Utils.flushBarErrorMessage('please enter 6 password', context);
            }else{
              Map data={
                'email': _emailController.text.toString(),
                'password': _passwordController.text.toString(),
              };
              authViewModel.loginApi(data, context);

              print('Api hit');
            }
          },),
        ],
      )),
    );
  }
}
