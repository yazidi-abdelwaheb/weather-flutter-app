import 'package:flutter/material.dart';
import 'package:my_app/screens/home/screens/weather.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(30),
        children: [
          TextButton(
            onPressed: () => const Home(),
            child: const Image(image: AssetImage("assets/home.png")),
          ),
          TextButton(
            onPressed: () => const Weather(),
            child: const Image(image: AssetImage("assets/weather.png")),
          ),
          TextButton(
            onPressed: () {},
            child: const Image(image: AssetImage("assets/gallery.png")),
          ),
          TextButton(
            onPressed: () {},
            child: const Image(image: AssetImage("assets/country.png")),
          ),
          TextButton(
            onPressed: () {},
            child: const Image(image: AssetImage("assets/setting.png")),
          ),
          TextButton(
            onPressed: () {},
            child: const Image(image: AssetImage("assets/contact.png")),
          ),
        ],
      ),
    );
  }
}
