import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/campaign_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/campaign_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';

class CreateCampaignScreen extends StatefulWidget {
  const CreateCampaignScreen({super.key});

  @override
  State<CreateCampaignScreen> createState() => _CreateCampaignScreenState();
}

class _CreateCampaignScreenState extends State<CreateCampaignScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _budgetController = TextEditingController();
  final _typeController = TextEditingController();
  final _criteriaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final campaignProvider = Provider.of<CampaignProvider>(
      context,
      listen: false,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Lansează o Campanie Nouă',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          CustomInput(
            controller: _titleController,
            label: 'Titlu Campanie',
            icon: Icons.campaign,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _descController,
            label: 'Descriere Solicitări',
            icon: Icons.text_snippet,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _budgetController,
            label: 'Buget Alocat (€)',
            icon: Icons.monetization_on,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _typeController,
            label: 'Tip Conținut (Reel, TikTok, Post)',
            icon: Icons.video_collection,
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: _criteriaController,
            label: 'Criterii (Ex: minim 5k followeri)',
            icon: Icons.verified,
          ),
          const SizedBox(height: 32),
          CustomButton(
            text: 'Publică Campania',
            onPressed: () async {
              if (authProvider.currentUser != null) {
                final newCampaign = CampaignModel(
                  id: '',
                  brandId: authProvider.currentUser!.uid,
                  title: _titleController.text,
                  description: _descController.text,
                  budget: double.tryParse(_budgetController.text) ?? 0.0,
                  contentType: _typeController.text,
                  criteria: _criteriaController.text,
                  deadline: DateTime.now().add(const Duration(days: 30)),
                  status: CampaignStatus.active,
                  imageUrls: [],
                );
                await campaignProvider.addCampaign(newCampaign);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Campanie publicată cu succes!'),
                    ),
                  );
                  _titleController.clear();
                  _descController.clear();
                  _budgetController.clear();
                  _typeController.clear();
                  _criteriaController.clear();
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
