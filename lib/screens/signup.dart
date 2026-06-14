
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupScreen extends StatefulWidget {
const SignupScreen({super.key});

@override
State<SignupScreen> createState() =>
_SignupScreenState();
}

class _SignupScreenState
extends State<SignupScreen> {
final TextEditingController nameController =
TextEditingController();

final TextEditingController emailController =
TextEditingController();

final TextEditingController passwordController =
TextEditingController();

bool isLoading = false;

@override
void dispose() {
nameController.dispose();
emailController.dispose();
passwordController.dispose();
super.dispose();
}

Future<void> createAccount() async {
if (nameController.text.trim().isEmpty ||
emailController.text.trim().isEmpty ||
passwordController.text.trim().isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(
"Please fill all fields"),
),
);
return;
}

setState(() {
isLoading = true;
});

try {
await FirebaseAuth.instance
    .createUserWithEmailAndPassword(
email: emailController.text.trim(),
password:
passwordController.text.trim(),
);

if (!mounted) return;

ScaffoldMessenger.of(context)
    .showSnackBar(
const SnackBar(
content: Text(
"Account Created Successfully",
),
),
);

Navigator.pop(context);
} on FirebaseAuthException catch (e) {
String message;

switch (e.code) {
case "email-already-in-use":
message =
"Email already exists";
break;

case "weak-password":
message =
"Password must be at least 6 characters";
break;

case "invalid-email":
message = "Invalid email";
break;

default:
message =
e.message ?? "Signup Failed";
}

ScaffoldMessenger.of(context)
    .showSnackBar(
SnackBar(
content: Text(message),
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
MediaQuery.of(context)
    .viewInsets
    .bottom,
),
child: SizedBox(
height:
MediaQuery.of(context)
    .size
    .height,
child: Center(
child: Container(
width:
MediaQuery.of(context)
    .size
    .width *
0.9,
padding:
const EdgeInsets.all(
30),
decoration:
BoxDecoration(
borderRadius:
BorderRadius
    .circular(25),
color: Colors.white
    .withOpacity(
0.08),
border: Border.all(
color: Colors.white
    .withOpacity(
0.15),
),
boxShadow: [
BoxShadow(
color: const Color(
0xff8DFF73)
    .withOpacity(
0.15),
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
Icons.person_add,
size: 70,
color:
Color(0xff8DFF73),
),

const SizedBox(
height: 15),

const Text(
"Create Account",
style: TextStyle(
color:
Colors.white,
fontSize: 30,
fontWeight:
FontWeight
    .bold,
),
),

const SizedBox(
height: 25),

TextField(
controller:
nameController,
style:
const TextStyle(
color:
Colors.white,
),
decoration:
InputDecoration(
hintText:
"Name",
hintStyle:
const TextStyle(
color: Colors
    .white60,
),
prefixIcon:
const Icon(
Icons.person,
color: Color(
0xff8DFF73),
),
filled: true,
fillColor:
Colors.white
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
emailController,
style:
const TextStyle(
color:
Colors.white,
),
decoration:
InputDecoration(
hintText:
"Email",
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
fillColor:
Colors.white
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
fillColor:
Colors.white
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
    : createAccount,
style:
ElevatedButton
    .styleFrom(
backgroundColor:
const Color(
0xff8DFF73),
foregroundColor:
Colors.black,
),
child:
isLoading
? const CircularProgressIndicator(
color:
Colors.black,
)
    : const Text(
"CREATE ACCOUNT",
style:
TextStyle(
fontWeight:
FontWeight.bold,
),
),
),
),

const SizedBox(
height: 10),

TextButton(
onPressed: () {
Navigator.pop(
context);
},
child: const Text(
"Already have an account? Login",
style: TextStyle(
color: Color(
0xff8DFF73),
),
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

