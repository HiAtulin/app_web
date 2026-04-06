import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  static const String id = '/orders-screen';
  OrdersScreen({Key? key}) : super(key: key);

  @override
  _OrdersScreenState createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
       child: Text('Orders Screen'),
    );
  }
}