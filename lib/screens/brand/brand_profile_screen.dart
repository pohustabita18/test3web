import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/brand_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/firestore_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';

class BrandProfileScreen extends StatefulWidget {
  const BrandProfileScreen({super.key});

  @override
  State<BrandProfileScreen> createState() => _BrandProfileScreenState();
}

class _BrandProfileScreenState extends State<BrandProfileScreen> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _domainController = TextEditingController();
  final _audienceController = TextEditingController();
  final _budgetController = TextEditingController();
  final _webController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final uid = Provider.of<AuthProvider>(context).currentUser?.uid;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Configurare Profil Brand',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          CustomInput(
            controller: _nameController,
            label: 'Nume Companie',
            icon: Icons.business,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _descController,
            label: 'Descriere Brand',
            icon: Icons.description,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _domainController,
            label: 'Domeniu de Activitate',
            icon: Icons.category,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _audienceController,
            label: 'Public Țintă',
            icon: Icons.group,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _budgetController,
            label: 'Buget Disponibil (€)',
            icon: Icons.euro,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _webController,
            label: 'Website',
            icon: Icons.link,
          ),
          const SizedBox(height: 32),
          CustomButton(
            text: 'Salvează Profilul',
            onPressed: () async {
              if (uid != null) {
                final brand = BrandModel(
                  uid: uid,
                  companyName: _nameController.text,
                  logoUrl: '',
                  description: _descController.text,
                  domain: _domainController.text,
                  targetAudience: _audienceController.text,
                  budget: double.tryParse(_budgetController.text) ?? 0.0,
                  website: _webController.text,
                );
                await FirestoreService().saveBrandProfile(brand);
                if (mounted)
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profil actualizat!')),
                  );
              }
            },
          ),
        ],
      ),
    );
  }
}
