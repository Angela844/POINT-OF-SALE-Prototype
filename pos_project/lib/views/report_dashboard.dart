import 'package:flutter/material.dart';

class ReportDashboard extends StatefulWidget {
  const ReportDashboard({super.key});

  @override
  State<ReportDashboard> createState() => _ReportDashboardState();
}

class _ReportDashboardState extends State<ReportDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Report Dashboard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text("will be displayed here"),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context,'/offline'); // back to previous screen
                },
                child: const Text("see transactions"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
