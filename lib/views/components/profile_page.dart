import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final dynamic user;
  const ProfilePage({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (user?.photoUrl != null)
              CircleAvatar(
                radius: 48,
                backgroundImage: NetworkImage(user.photoUrl),
              )
            else
              const CircleAvatar(radius: 48, child: Icon(Icons.person)),
            const SizedBox(height: 16),
            Text(
              user?.name ?? '',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(user?.email ?? ''),
          ],
        ),
      ),
    );
  }
}
