import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_language.dart';
import '../provider/plan_provider.dart';

class PlansPage extends StatefulWidget {
  const PlansPage({super.key});

  @override
  State<PlansPage> createState() => _PlansPageState();
}

class _PlansPageState extends State<PlansPage> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlanProvider>().loadPlans();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppLanguage>().strings;
    final provider = context.watch<PlanProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(s["plans"]!),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(PlanProvider provider) {
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (provider.error != null) {
      return Center(
        child: Text(
          provider.error!,
          style: const TextStyle(color: Colors.red),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (provider.plans.isEmpty) {
      return const Center(
        child: Text("No plans found"),
      );
    }

    return ListView.builder(
      itemCount: provider.plans.length,
      itemBuilder: (context, index) {
        final plan = provider.plans[index];

        return Card(
          margin:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: const Icon(Icons.policy),
            title: Text(plan.name),
            subtitle: Text("Plan ID: ${plan.id}"),
          ),
        );
      },
    );
  }
}