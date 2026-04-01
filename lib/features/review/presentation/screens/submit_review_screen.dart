import 'package:flutter/material.dart';
// TODO: implement
class SubmitReviewScreen extends StatelessWidget {
  const SubmitReviewScreen({super.key, required this.kreatorId, required this.projectId});
  final String kreatorId, projectId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Submit Review')));
}
