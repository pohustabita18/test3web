import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/application_model.dart';
import '../../providers/application_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/campaign_provider.dart';

class CampaignsScreen extends StatefulWidget {
  const CampaignsScreen({super.key});

  @override
  State<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends State<CampaignsScreen> {
  String selectedContentType = 'Toate';
  double minBudget = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CampaignProvider>(
        context,
        listen: false,
      ).fetchAllActiveCampaigns();
    });
  }

  @override
  Widget build(BuildContext context) {
    final campaignProvider = Provider.of<CampaignProvider>(context);

    final appProvider = Provider.of<ApplicationProvider>(
      context,
      listen: false,
    );

    final currentUserId = Provider.of<AuthProvider>(context).currentUser?.uid;

    final filteredCampaigns = campaignProvider.campaigns.where((camp) {
      final matchesType =
          selectedContentType == 'Toate' ||
          camp.contentType == selectedContentType;

      final matchesBudget = camp.budget >= minBudget;

      return matchesType && matchesBudget;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Campanii Disponibile',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedContentType,
                  decoration: const InputDecoration(
                    labelText: 'Tip Conținut',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Toate', child: Text('Toate')),
                    DropdownMenuItem(value: 'Postare', child: Text('Postare')),
                    DropdownMenuItem(value: 'Story', child: Text('Story')),
                    DropdownMenuItem(value: 'Reel', child: Text('Reel')),
                    DropdownMenuItem(value: 'Video', child: Text('Video')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedContentType = value!;
                    });
                  },
                ),
              ),

              const SizedBox(width: 20),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Buget minim: ${minBudget.round()} RON'),
                    Slider(
                      value: minBudget,
                      min: 0,
                      max: 5000,
                      divisions: 50,
                      label: minBudget.round().toString(),
                      onChanged: (value) {
                        setState(() {
                          minBudget = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Expanded(
            child: campaignProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredCampaigns.isEmpty
                ? const Center(
                    child: Text('Nu există campanii care corespund filtrului.'),
                  )
                : ListView.builder(
                    itemCount: filteredCampaigns.length,
                    itemBuilder: (context, index) {
                      final camp = filteredCampaigns[index];

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 16),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                camp.title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(camp.description),

                              const SizedBox(height: 10),

                              Text('Tip conținut: ${camp.contentType}'),

                              const SizedBox(height: 6),

                              Text(
                                'Buget: ${camp.budget.toStringAsFixed(0)} RON',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text('Criterii: ${camp.criteria}'),

                              const SizedBox(height: 6),

                              Text(
                                'Deadline: ${camp.deadline.day}/${camp.deadline.month}/${camp.deadline.year}',
                              ),

                              const SizedBox(height: 16),

                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                  ),
                                  onPressed: () async {
                                    if (currentUserId == null) {
                                      return;
                                    }

                                    final app = ApplicationModel(
                                      id: '',
                                      campaignId: camp.id,
                                      creatorId: currentUserId,
                                      message:
                                          'Sunt interesat de această campanie.',
                                      status: AppStatus.pending,
                                      appliedAt: DateTime.now(),
                                    );

                                    await appProvider.apply(app);

                                    if (!mounted) {
                                      return;
                                    }

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Aplicație trimisă cu succes!',
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text('Aplică rapid'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
