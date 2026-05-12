import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:to_do_app/ui_screens/register_screen.dart';
import 'package:to_do_app/widgets/app_button_widget.dart';
import 'package:to_do_app/widgets/app_text_field.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Login",
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.secondary,
                ),
              ),
            ),
            AppTextField(
              hinttext: "enter your name",
              labelText: "username",
              controller: usernameController,
            ),
            AppTextField(
              hinttext: "enter your password",
              labelText: "password",
              ispassword: true,
            ),
            SizedBox(height: 20),

            AppButtonWidget(text: "log in", onpressed: () {}),
            const SizedBox(height: 15),

            SizedBox(
              width: 490,
              child: Row(
                children: [
                  Expanded(
                    child: Divider(
                      height: 10,
                      thickness: 0.7,
                      color: colorScheme.secondary,
                    ),
                  ),
                  Text("OR", style: TextStyle(color: Color(0xff979797))),
                  Expanded(
                    child: Divider(
                      height: 10,
                      thickness: 0.7,
                      color: colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),

            ButtonWidget(
              text: "Login with google",
              onpressed: () {},
              imagePath: "assets/icons/google.png",
            ),
            const SizedBox(height: 15),
            ButtonWidget(
              text: "Login with apple",
              onpressed: () {},
              imagePath: "assets/icons/apple.png",
            ),

            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don’t have an account?",
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(width: 5),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                    );
                  },
                  child: Text(
                    "register",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ButtonWidget extends StatefulWidget {
  final String text;
  final VoidCallback onpressed;
  final String? imagePath;
  // final bool isloading;
  const ButtonWidget({
    super.key,
    required this.text,
    required this.onpressed,
    this.imagePath,
    // this.isloading = false,
  });

  @override
  State<ButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: widget.onpressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (widget.imagePath != null) ...[
              Image.asset(widget.imagePath!, width: 24, height: 24),
              const SizedBox(width: 10),
            ],
            Text(
              widget.text,
              style: textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
