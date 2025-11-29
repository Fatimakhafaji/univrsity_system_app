import 'dart:async';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Internetconnectivitywidget extends StatefulWidget {
  final Widget child;
  const Internetconnectivitywidget({super.key, required this.child});

  @override
  State<Internetconnectivitywidget> createState() =>
      _InternetconnectivitywidgetState();
}

class _InternetconnectivitywidgetState
    extends State<Internetconnectivitywidget> {
  bool isConnected = true;
  late final Connectivity connectivity;
  StreamSubscription<List<ConnectivityResult>>? subscription;

  @override
  void initState() {
    super.initState();
    connectivity = Connectivity();
    initConnectivity();
    startListening();
  }

  Future<void> initConnectivity() async {
    try {
      final result = await connectivity.checkConnectivity();
      updateConnectionStatus(result);
    } catch (e) {
      debugPrint('Error checking connectivity: $e');
    }
  }

  void startListening() {
    subscription = connectivity.onConnectivityChanged.listen(
      updateConnectionStatus,
    );
  }

  void updateConnectionStatus(List<ConnectivityResult> results) {
    if (mounted) {
      setState(() {
        isConnected = !results.contains(ConnectivityResult.none);
      });
    }
  }

  @override
  void dispose() {
    subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isConnected
        ? widget.child
        : Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.wifi_off, size: 100.sp, color: Colors.red),
              SizedBox(height: 20.sp),
              Text(
                'No Internet Connection',
                style: TextStyle(fontSize: 24.sp, color: Colors.red),
              ),
            ],
          ),
        );
  }
}
