import 'package:flutter/material.dart';

class DeviceViewSwitcher extends StatefulWidget {
  final Widget mobileView;
  final Widget desktopView;
  const DeviceViewSwitcher(
      {super.key, required this.mobileView, required this.desktopView});

  @override
  State<DeviceViewSwitcher> createState() => _DeviceViewSwitcherState();
}

class _DeviceViewSwitcherState extends State<DeviceViewSwitcher> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 720) {
          return widget.mobileView;
        } else {
          return widget.desktopView;
        }
      },
    );
  }
}
