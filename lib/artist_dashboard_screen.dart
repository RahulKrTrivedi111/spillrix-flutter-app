import 'package:flutter/material.dart';

class ArtistDashboardScreen extends StatelessWidget {
  const ArtistDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Artist Dashboard'),
      ),
      body: ListView(
        children: [
          const Text(
            'Welcome, Artist!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Upload and manage your music tracks',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement upload track functionality
            },
            child: const Text('Upload New Track'),
          ),
          const SizedBox(height: 32),
          DataTable(
            columns: const [
              DataColumn(label: Text('Title')),
              DataColumn(label: Text('Genre')),
              DataColumn(label: Text('Status')),
            ],
            rows: const [
              // TODO: Replace with actual data from Supabase
              DataRow(cells: [
                DataCell(Text('Track 1')),
                DataCell(Text('Pop')),
                DataCell(Text('Pending')),
              ]),
              DataRow(cells: [
                DataCell(Text('Track 2')),
                DataCell(Text('Rock')),
                DataCell(Text('Approved')),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}
