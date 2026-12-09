import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  //ngambil data dari fire base
  final _auth = FirebaseAuth.instance;

  Future<void> _login() async{
    if (!_formKey.currentState!.validate()) return;
    try{
      await _auth.signInWithEmailAndPassword(
        email: _emailController.text, 
        password: _passwordController.text
      );
    }on FirebaseAuthException catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content:Text('Login Gagal: ${_getFirebaseErrorMessage(e)}'))
      );
    }
  }

  Future<void> _register() async{
    if (!_formKey.currentState!.validate()) return;
    try{
      await _auth.createUserWithEmailAndPassword(
        email: _emailController.text, 
        password: _passwordController.text
      );
    }on FirebaseAuthException catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content:Text('Register Gagal: ${_getFirebaseErrorMessage(e)}'))
      );
    }
  }

  String _getFirebaseErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Format alamat email tidak valid.';
      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan.';
      case 'user-not-found':
        return 'Email tidak terdaftar. Silakan register terlebih dahulu.';
      case 'wrong-password':
        return 'Password yang Anda masukkan salah.';
      case 'invalid-credential':
        return 'Email atau password salah, atau akun belum terdaftar.';
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Silakan gunakan email lain atau Login.';
      case 'weak-password':
        return 'Password terlalu lemah (minimal 6 karakter).';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan gagal. Coba lagi beberapa saat.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet. Periksa jaringan Anda.';
      default:
        return e.message ?? 'Terjadi kesalahan autentikasi.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login atau register'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "Masukan email",
                  border: OutlineInputBorder() 
                ),
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return 'email tidak boleh kosong';
                  }
                  if(!value!.contains('@')){
                    return 'email harus mengandung @';
                  }
                  return null;
                },
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: "password",
                  border: OutlineInputBorder()
                ),
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return 'password tidak boleh kosong';
                  }
                  if(value.length < 6){
                    return 'password minimal 6 karakter';
                  }
                },
                obscureText: true,
              ),
            ),
            SizedBox(height: 10,),
        
            Row(
              mainAxisAlignment: .center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white
                  ),
                  onPressed: _login, 
                  child: Text("Login")
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white
                  ),
                  onPressed: _register, 
                  child: Text("Register")
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}