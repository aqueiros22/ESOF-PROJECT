import 'package:flutter/material.dart';
import 'package:flutter_application_1/login/users.dart';
import 'package:flutter_application_1/login/sqlite.dart';
import 'package:flutter_application_1/login/login.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class SignUpHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Row(
          children: <Widget>[
            Text('Feira', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(width: 8),
          ],
        ),
      ),
    
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ElevatedButton(
              child: Text('Login'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
                )
            ),
            ElevatedButton(
              child: Text('Register'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUp()),
                );
              },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent, // Define a cor de fundo do botão
                )
            ),
            SizedBox(height: 20),
            Opacity(
              opacity: 0.5,
              child: Image(
                image: AssetImage('lib/assets/LogoFeira.png'),
                height: 400,
              ),
            )
          ],
        ),
      ),
    );
  }
}
class _SignUpState extends State<SignUp> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final emailController = TextEditingController();
  final nameController = TextEditingController(); // Added for capturing the user's name

  final formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [ Image(
                  image: AssetImage('lib/assets/LogoFeira.png'),
                    height: 200,
                ),
                  const ListTile(
                    title: Text(
                      "Register New Account",
                      style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                    ),
                  ),
                  _buildInputField(nameController, "Name", Icons.person, // Changed to capture the user's name
                      validator: (value) {
                    if (value!.isEmpty) {
                      return "Name is required";
                    }
                    if(value.length < 6) {
                      return "Name must be at least 6 characters long";
                    }
                    return null;
                  }),
                  _buildInputField(usernameController, "Username", Icons.person,
                      validator: (value) {
                    if (value!.isEmpty) {
                      return "Username is required";
                    }
                    if(value.length < 6) {
                      return "Username must be at least 6 characters long";
                    }
                    return null;
                  }),
                  _buildInputField(emailController, "Email", Icons.email,
                      validator: (value) {
                    if (value!.isEmpty) {
                      return "Email is required";
                    } else if (!value.contains('@')) {
                      return "Invalid email";
                    }
                    if(value.length < 6) {
                      return "Email must be at least 6 characters long";
                    }
                    return null;
                  }),
                  _buildPasswordField(passwordController, "Password"),
                  _buildPasswordField(confirmPasswordController, "Confirm Password"),
                  const SizedBox(height: 10),
                  _buildSignUpButton(context),
                  _buildLoginLink(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(TextEditingController controller, String hintText,
      IconData icon, {required FormFieldValidator<String>? validator}) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.deepPurple.withOpacity(.2),
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          icon: Icon(icon),
          border: InputBorder.none,
          hintText: hintText,
        ),
      ),
    );
  }

  Widget _buildPasswordField(TextEditingController controller, String hintText) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.deepPurple.withOpacity(.2),
      ),
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value!.isEmpty) {
            return "$hintText is required";
          } else if (controller == confirmPasswordController &&
              passwordController.text != confirmPasswordController.text) {
            return "Passwords don't match";
          }
          return null;
        },
        obscureText: !isPasswordVisible,
        decoration: InputDecoration(
          icon: Icon(Icons.lock),
          border: InputBorder.none,
          hintText: hintText,
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                isPasswordVisible = !isPasswordVisible;
              });
            },
            icon: Icon(isPasswordVisible ? Icons.visibility : Icons.visibility_off),
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpButton(BuildContext context) {
    return Container(
      height: 55,
      width: MediaQuery.of(context).size.width * .9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.deepPurple,
      ),
      child: TextButton(
        onPressed: () {
          if (formKey.currentState!.validate()) {
            final db = DatabaseHelper();
            db
                .signup(
                  Users(
                    usrName: usernameController.text,
                    usrPassword: passwordController.text,
                    usrEmail: emailController.text, 
                    name: nameController.text, // Added to capture the user's name
                  ),
                )
                .whenComplete(() {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
              );
            });
          }
        },
        child: const Text(
          "SIGN UP",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildLoginLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account?"),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginScreen(),
              ),
            );
          },
          child: const Text("Login"),
        ),
      ],
    );
  }
}