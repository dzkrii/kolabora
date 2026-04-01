import 'package:flutter/material.dart';
// TODO: implement
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key, required this.email, required this.password, required this.fullName});
  final String email, password, fullName;
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Role Selection')));
}
