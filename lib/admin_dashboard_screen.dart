import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  List<Map<String, dynamic>> _tracks = [];
  List<Map<String, dynamic>> _profiles = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final tracksResponse = await Supabase.instance.client
          .from('tracks')
          .select('*, profiles(username)'); // Use profiles(username) to match the data model

      final profilesResponse = await Supabase.instance.client
          .from('profiles')
          .select('*');

      setState(() {
        _tracks = List<Map<String, dynamic>>.from(tracksResponse);
        _profiles = List<Map<String, dynamic>>.from(profilesResponse);
      });
    } on PostgrestException catch (error) {
      // This is the correct way to catch a Supabase error
      print('Supabase error: ${error.message}');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching data: ${error.message}')),
        );
      }
    } catch (error) {
      // This catches any other general errors
      print('Unexpected error: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('An unexpected error occurred')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
      ),
      body: ListView(
        children: [
          DataTable(
            columns: const [
              DataColumn(label: Text('Title')),
              DataColumn(label: Text('Artist')),
              DataColumn(label: Text('Genre')),
              DataColumn(label: Text('Status')),
            ],
            rows: _tracks.map((track) => DataRow(cells: [
                  DataCell(Text(track['title'] ?? '')),
                  DataCell(Text(track['profiles']?['name'] ?? '')),
                  DataCell(Text(track['genre'] ?? '')),
                  DataCell(Text(track['status'] ?? '')),
                ])).toList(),
          ),
          const SizedBox(height: 16),
          DataTable(
            columns: const [
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Email')),
              DataColumn(label: Text('Role')),
            ],
            rows: _profiles.map((profile) => DataRow(cells: [
                  DataCell(Text(profile['name'] ?? '')),
                  DataCell(Text(profile['email'] ?? '')),
                  DataCell(Text(profile['role'] ?? '')),
                ])).toList(),
          ),
        ],
      ),
    );
  }
}
