import 'package:flutter/material.dart';

Future<void> showSnackBarMessage(BuildContext context, String message) async {
  await Future.delayed(Duration(seconds: 5));
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
