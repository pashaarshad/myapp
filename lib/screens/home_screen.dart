import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/alarm_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Travel Alarms', style: GoogleFonts.oswald(fontSize: 24, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Consumer<AlarmProvider>(
        builder: (context, alarmProvider, child) {
          if (alarmProvider.alarms.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.alarm_off, size: 100, color: Colors.grey),
                  const SizedBox(height: 20),
                  Text(
                    'No Alarms Set',
                    style: GoogleFonts.roboto(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: alarmProvider.alarms.length,
            itemBuilder: (context, index) {
              final alarm = alarmProvider.alarms[index];
              return ListTile(
                title: Text(alarm.name, style: GoogleFonts.roboto(fontSize: 16)),
                subtitle: Text(
                  'Lat: ${alarm.location.latitude.toStringAsFixed(2)}, Lng: ${alarm.location.longitude.toStringAsFixed(2)}',
                  style: GoogleFonts.roboto(fontSize: 14),
                ),
                trailing: Switch(
                  value: alarm.isActive,
                  onChanged: (value) {
                    alarmProvider.toggleAlarm(alarm.id, value);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/set-alarm'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
