import 'package:car_selector/gemini_api.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  final String car;
  final String carName;
  const DetailsPage({super.key, required this.car, required this.carName});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.carName),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.car,
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ));
  }
}
