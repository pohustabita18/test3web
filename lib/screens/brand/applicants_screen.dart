import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/application_model.dart';
import '../../providers/application_provider.dart';
import '../../widgets/status_badge.dart';

class ApplicantsScreen extends StatefulWidget {
  final String campaignId;
  const ApplicantsScreen({super.key, required this.campaignId});

  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApplicationProvider>(
        context,
        listen: false,
      ).fetchApplicantsForCampaign(widget.campaignId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<ApplicationProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Cereri de înscriere')),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: appProvider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: appProvider.applicants.length,
                itemBuilder: (context, index) {
                  final app = appProvider.applicants[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ID Creator: ${app.creatorId}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text('Mesaj/Propunere: "${app.message}"'),
                              ],
                            ),
                          ),
                          StatusBadge(
                            status: app.status.toString().split('.').last,
                          ),
                          const SizedBox(width: 16),
                          if (app.status == AppStatus.pending) ...[
                            IconButton(
                              icon: const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              ),
                              onPressed: () => appProvider.updateStatus(
                                app.id,
                                AppStatus.accepted,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.cancel, color: Colors.red),
                              onPressed: () => appProvider.updateStatus(
                                app.id,
                                AppStatus.rejected,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
