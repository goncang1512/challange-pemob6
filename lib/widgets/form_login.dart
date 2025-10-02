import 'package:challenge/widgets/textfield.dart';
import 'package:flutter/material.dart';

class FormLogin extends StatefulWidget {
  const FormLogin({super.key});

  @override
  State<FormLogin> createState() => _FormLogin();
}

class _FormLogin extends State<FormLogin> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFieldLogin(
            label: "Email",
            placeholder: "Masukkan email",
            icon: Icons.email,
          ),
          const SizedBox(height: 10),
          TextFieldLogin(
            label: "Password",
            placeholder: "*******",
            icon: Icons.lock,
            type: "password",
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity, // biar full lebar
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ), // cukup vertical saja
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              child: const Text(
                "Login",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Divider(
                  color: Colors.grey, // warna garis
                  thickness: 1, // ketebalan garis
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text("atau", style: TextStyle(color: Colors.grey)),
              ),
              Expanded(child: Divider(color: Colors.grey, thickness: 1)),
            ],
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity, // biar full lebar
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ), // cukup vertical saja
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(
                    // bordernya
                    color: Color.fromARGB(255, 199, 199, 199), // warna border
                    width: 1, // ketebalan border
                  ),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    "https://i.pinimg.com/1200x/c8/b8/12/c8b8129127bada9fa699aeba388b3b2b.jpg", // masukkan logo Google di folder assets
                    height: 24,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Login dengan Google",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Belum punya akun?", style: TextStyle(fontSize: 16)),

              const SizedBox(width: 5),

              GestureDetector(
                onTap: () {},
                child: Text(
                  "Daftar",
                  style: TextStyle(color: Colors.green, fontSize: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
