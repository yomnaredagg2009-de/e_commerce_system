import 'package:e_commerce_system/providers/register_provider.dart';
import 'package:e_commerce_system/screens/login_page.dart';
import 'package:e_commerce_system/widgets/customtext.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final objProvider = context.read<RegisterProvider>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formkey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Image.network(
                  "https://api.dicebear.com/9.x/avataaars/png?seed=Yomna",
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Register",
                style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                "Please register to Login.",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 20),
              Customtextformfield(
                label: "UserName",
                hint: "UserName",
                customdata: Icons.person_outline,
                controller: name,
              ),
              Customtextformfield(
                label: "PhoneNumper",
                hint: "phone",
                customdata: Icons.phone,
                controller: phone,
              ),
              Customtextformfield(
                label: "Email",
                hint: "email",
                customdata: Icons.email,
                controller: email,
              ),
              Customtextformfield(
                label: "Password",
                hint: "password",
                customdata: Icons.password,
                controller: pass,
              ),
              const SizedBox(height: 20),
              SizedBox(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff123B63),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      final sucss = await objProvider.sign(
                        name: name.text,
                        phone: phone.text,
                        email: email.text,
                        pass: pass.text,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(objProvider.model?.message ?? ""),
                          backgroundColor: sucss
                              ? Colors.blueGrey
                              : Colors.redAccent,
                        ),
                      );

                      if (sucss) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => LoginPage()),
                        );
                      }
                    }
                  },
                  child: const Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: Text("have account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
