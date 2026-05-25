import 'package:flutter/material.dart';
import '../../models/user_model.dart';
import 'register_screen.dart';

class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Ești Brand sau Creator de Conținut?',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Alege tipul de cont potrivit nevoilor tale.',
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),
              _buildRoleCard(
                context,
                title: 'Sunt un BRAND / COMPANIE',
                subtitle:
                    'Vreau să recrutez creatori și să lansez campanii comerciale.',
                icon: Icons.business,
                role: UserRole.brand,
              ),
              const SizedBox(height: 20),
              _buildRoleCard(
                context,
                title: 'Sunt un CREATOR DE CONȚINUT',
                subtitle:
                    'Vreau să colaborez cu branduri și să monetizez postările.',
                icon: Icons.camera_alt,
                role: UserRole.creator,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required UserRole role,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RegisterScreen(role: role)),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!, width: 2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
