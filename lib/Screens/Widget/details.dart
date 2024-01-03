import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Models/orderMod.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:pharma/Styles/Colors.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Details'),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 195, 188, 188),
                  blurRadius: 4,
                  spreadRadius: 2,
                )
              ],
            ),
            child: Align(
              child: Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                child: Text(
                  'Order Details',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                _buildOrderInfo('Order ID', order.id.toString()),
                _buildOrderInfo('Status', order.status),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Products:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          _buildProductList(order.products),
        ],
      ),
    );
  }

  Widget _buildOrderInfo(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildProductList(List<productModel>? products) {
    if (products != null && products.isNotEmpty) {
      return Expanded(
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: ListTile(
                title: Text(product.commercialName),
                subtitle: Text('Quantity: ${product.quantity}'),
              ),
            );
          },
        ),
      );
    } else {
      return Text('No products in this order');
    }
  }
}
