import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';

class Navbar extends StatelessWidget implements PreferredSizeWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return AppBar(
      elevation: 1,
      backgroundColor: Colors.white,
      title: Row(
        children: [
          Icon(
            Icons.bolt,
            color: Theme.of(context).colorScheme.primary,
            size: 30,
          ),
          const SizedBox(width: 8),
          Text(
            'NetCreator',
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
        ],
      ),
      actions: [
        if (authProvider.currentUser != null) ...[
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                authProvider.currentUser!.email,
                style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () async {
              await authProvider.logout();
              if (context.mounted)
                Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
          ),
        ],
      ],
    );
  }

  @override
  // SCHIMBĂ DIN "Size get size" ÎN "Size get preferredSize"
  Size get preferredSize => const Size.fromHeight(60);
}

@override
// TODO: implement preferredSize
Size get preferredSize => throw UnimplementedError();
