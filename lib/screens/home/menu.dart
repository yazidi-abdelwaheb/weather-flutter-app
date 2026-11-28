import 'package:flutter/material.dart';

class PageItem {
  final String title;
  final IconData icon;

  const PageItem({
    required this.title,
    required this.icon,
  });
}

const List<PageItem> pages = [
  PageItem(
    title: "Home",
    icon: Icons.home,
  ),
  PageItem(
    title: "Weather",
    icon: Icons.cloud,
  ),
  PageItem(
    title: "Gallery",
    icon: Icons.image,
  ),
  PageItem(
    title: "Country",
    icon: Icons.public,
  ),
  PageItem(
    title: "Contact",
    icon: Icons.contact_mail,
  ),
  PageItem(
    title: "Settings",
    icon: Icons.settings,
  ),
];
