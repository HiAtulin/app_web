import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void manageHttpResponse({
  required http.Response response,
  required BuildContext context,
  required VoidCallback onSuccess,
}) {
  switch (response.statusCode) {
    case 200:
      onSuccess();
      break;
    case 400:
      final msg = jsonDecode(response.body)['msg'];
      showSnackBar(context, msg != null ? msg.toString() : 'Bad request');
      break;
    case 500:
      final msg = jsonDecode(response.body)['msg'];
      showSnackBar(context, msg != null ? msg.toString() : 'Server error');
      break;
    case 201:
      onSuccess();
      break;
    default:
      showSnackBar(context, 'Error: ${response.statusCode}');
  }
}

void showSnackBar(BuildContext context, String title) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(title)));
}
