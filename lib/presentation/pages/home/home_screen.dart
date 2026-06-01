import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/sos/sos_bloc.dart';
import '../../blocs/sos/sos_event.dart';
import '../../blocs/sos/sos_state.dart';
import '../contacts/contacts_screen.dart';
import '../maps/safe_route_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  void _triggerSOS(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm SOS', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to trigger an SOS alert? This will share your live location and notify your emergency contacts.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              final userId = FirebaseAuth.instance.currentUser?.uid ?? '';
              final userName = FirebaseAuth.instance.currentUser?.displayName ?? 'User';
              context.read<SOSBloc>().add(TriggerSOS(userId: userId, userName: userName));
            },
            child: const Text('YES, SEND HELP', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SOSBloc, SOSState>(
      listener: (context, state) {
        if (state is SOSActive) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        } else if (state is SOSError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('SafeHer Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                context.read<AuthBloc>().add(AuthLogoutRequested());
              },
            )
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Huge Red SOS Button
              Center(
                child: BlocBuilder<SOSBloc, SOSState>(
                  builder: (context, state) {
                    if (state is SOSLoading) {
                      return const CircularProgressIndicator(color: Colors.red);
                    }
                    return InkWell(
                      onTap: () => _triggerSOS(context),
                      borderRadius: BorderRadius.circular(100),
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.5),
                              blurRadius: 30,
                              spreadRadius: 10,
                            )
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            'SOS',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Press to send emergency alerts',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const Spacer(),
              // Quick Actions Grid
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)
                    ]
                  ),
                  child: GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    children: [
                      _buildActionItem(context, Icons.location_on, 'Share Location', Colors.blue, null),
                      _buildActionItem(context, Icons.contacts, 'Contacts', Colors.orange, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactsScreen()));
                      }),
                      _buildActionItem(context, Icons.map, 'Safe Route', Colors.green, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const SafeRouteScreen()));
                      }),
                      _buildActionItem(context, Icons.history, 'History', Colors.purple, null),
                      _buildActionItem(context, Icons.local_hospital, 'Nearby Help', Colors.teal, null),
                      _buildActionItem(context, Icons.settings, 'Settings', Colors.grey, null),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String label, Color color, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
