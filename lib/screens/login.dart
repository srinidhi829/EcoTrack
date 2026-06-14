
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'signup.dart';
import '../main.dart';

class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});

@override
State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
final TextEditingController emailController =
TextEditingController();

final TextEditingController passwordController =
TextEditingController();

bool isLoading = false;

@override
void dispose() {
emailController.dispose();
passwordController.dispose();
super.dispose();
}

Future<void> loginUser() async {
if (emailController.text.trim().isEmpty ||
passwordController.text.trim().isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(
"Please enter email and password",
),
),
);
return;
}

setState(() {
isLoading = true;
});

try {
UserCredential userCredential =
await FirebaseAuth.instance
    .signInWithEmailAndPassword(
email: emailController.text.trim(),
password: passwordController.text.trim(),
);

print(
"Logged in user: ${userCredential.user?.email}",
);

if (!mounted) return;

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (context) =>
const HomeScreen(),
),
);
} on FirebaseAuthException catch (e) {
String message;

switch (e.code) {
case "user-not-found":
message = "User not found";
break;

case "wrong-password":
message = "Wrong password";
break;

case "invalid-email":
message = "Invalid email";
break;

case "invalid-credential":
message =
"Invalid email or password";
break;

default:
message =
e.message ?? "Login Failed";
}

ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(message),
),
);
} catch (e) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(e.toString()),
),
);
}

if (mounted) {
setState(() {
isLoading = false;
});
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
resizeToAvoidBottomInset: true,
body: Container(
width: double.infinity,
decoration: const BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: [
Color(0xff02110A),
Color(0xff0A2216),
Color(0xff143A2B),
],
),
),
child: SingleChildScrollView(
padding: EdgeInsets.only(
bottom:
MediaQuery.of(context).viewInsets.bottom,
),
child: SizedBox(
height:
MediaQuery.of(context).size.height,
child: Center(
child: Container(
width:
MediaQuery.of(context).size.width *
0.9,
padding:
const EdgeInsets.all(30),
decoration: BoxDecoration(
borderRadius:
BorderRadius.circular(25),
color: Colors.white
    .withOpacity(0.08),
border: Border.all(
color: Colors.white
    .withOpacity(0.15),
),
boxShadow: [
BoxShadow(
color: const Color(
0xff8DFF73)
    .withOpacity(0.15),
blurRadius: 25,
spreadRadius: 2,
),
],
),
child: Column(
mainAxisSize:
MainAxisSize.min,
children: [
const Icon(
Icons.eco,
size: 70,
color:
Color(0xff8DFF73),
),

const SizedBox(
height: 15),

const Text(
"EcoTrack",
style: TextStyle(
color: Colors.white,
fontSize: 32,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 8),

const Text(
"Track Today, Save Tomorrow",
style: TextStyle(
color:
Colors.white70,
fontSize: 15,
),
),

const SizedBox(
height: 30),

TextField(
controller:
emailController,
style:
const TextStyle(
color:
Colors.white,
),
decoration:
InputDecoration(
hintText: "Email",
hintStyle:
const TextStyle(
color: Colors
    .white60,
),
prefixIcon:
const Icon(
Icons.email,
color: Color(
0xff8DFF73),
),
filled: true,
fillColor: Colors
    .white
    .withOpacity(
0.08),
border:
OutlineInputBorder(
borderRadius:
BorderRadius
    .circular(
15),
borderSide:
BorderSide
    .none,
),
),
),

const SizedBox(
height: 15),

TextField(
controller:
passwordController,
obscureText:
true,
style:
const TextStyle(
color:
Colors.white,
),
decoration:
InputDecoration(
hintText:
"Password",
hintStyle:
const TextStyle(
color: Colors
    .white60,
),
prefixIcon:
const Icon(
Icons.lock,
color: Color(
0xff8DFF73),
),
filled: true,
fillColor: Colors
    .white
    .withOpacity(
0.08),
border:
OutlineInputBorder(
borderRadius:
BorderRadius
    .circular(
15),
borderSide:
BorderSide
    .none,
),
),
),

const SizedBox(
height: 25),

SizedBox(
width:
double.infinity,
height: 55,
child:
ElevatedButton(
onPressed:
isLoading
? null
    : loginUser,
style:
ElevatedButton
    .styleFrom(
backgroundColor:
const Color(
0xff8DFF73),
foregroundColor:
Colors.black,
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
15),
),
),
child:
isLoading
? const CircularProgressIndicator(
color:
Colors.black,
)
    : const Text(
"LOGIN",
style:
TextStyle(
fontWeight:
FontWeight.bold,
fontSize:
16,
),
),
),
),

const SizedBox(
height: 10),

TextButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder:
(context) =>
const SignupScreen(),
),
);
},
child: const Text(
"Don't have an account? Sign Up",
style: TextStyle(
color: Color(
0xff8DFF73),
fontWeight:
FontWeight
    .bold,
),
),
),

const SizedBox(
height: 10),

const Text(
"Powered by EcoTrack 🌱",
style: TextStyle(
color:
Colors.white54,
fontSize: 12,
),
),
],
),
),
),
),
),
),
);
}
}

