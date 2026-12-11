import 'package:flutter/material.dart';

class Loading extends StatelessWidget {
  const Loading({super.key, required this.load});

  final VoidCallback load;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text("Loading"),
          ElevatedButton(
            onPressed: load,
            child: Text("Retry"),
          ),
        ],
      ),
    );
  }
}

