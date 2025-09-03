import 'package:flutter/material.dart';

class SimpleTile extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const SimpleTile({Key? key, required this.title, this.trailing})
      : super(key: key);

  @override
  Widget build(BuildContext context) =>
      ListTile(title: Text(title), trailing: trailing);
}
