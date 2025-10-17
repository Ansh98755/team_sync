import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth/auth_bloc.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authBloc = context.watch<AuthBloc>();
    final auth = authBloc.state;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.teal[100],
                  child: Icon(Icons.person, size: 50, color: Colors.teal),
                ),
                SizedBox(height: 16),
                Text(
                  auth.name.isEmpty ? 'No user' : auth.name,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Role: ${auth.role}',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => _showEditProfileDialog(context, authBloc),
                      child: Text('Edit Profile', style: TextStyle(fontSize: 16)),
                    ),
                    SizedBox(width: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        context.read<AuthBloc>().add(Logout());
                        Navigator.pushReplacementNamed(context, '/');
                      },
                      child: Text('Logout', style: TextStyle(fontSize: 16)),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, AuthBloc authBloc) {
    final auth = authBloc.state;
    final nameCtrl = TextEditingController(text: auth.name);
    final phoneCtrl = TextEditingController();
    String role = auth.role.isEmpty ? 'Member' : auth.role;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Edit Profile'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(labelText: 'Name'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: phoneCtrl,
                  decoration: InputDecoration(labelText: 'Phone Number'),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: role,
                  items: ['Admin', 'Member']
                      .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) role = v;
                  },
                  decoration: InputDecoration(labelText: 'Role'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel')),
            TextButton(
              onPressed: () {
                final newName = nameCtrl.text.trim();
                // final phone = phoneCtrl.text.trim(); // save if needed
                authBloc.add(LoginAs(role, newName));
                Navigator.pop(ctx);
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
