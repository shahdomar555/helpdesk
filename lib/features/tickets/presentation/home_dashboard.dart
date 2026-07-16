import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../auth/presentation/auth_provider.dart';
import 'tickets_provider.dart';

class HomeDashboard extends ConsumerWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final authState = ref.watch(authProvider);
    final currentUser = authState.user;
    final tickets = ref.watch(filteredTicketsProvider);
    final myTickets =
        tickets.where((t) => t.creatorId == currentUser?.id).toList();

    final openCount =
        myTickets.where((t) => t.status.name == 'open').length;
    final inProgressCount =
        myTickets.where((t) => t.status.name == 'inProgress').length;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'home'.tr(),
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              '${'welcome_back'.tr()}, ${currentUser?.username ?? ""}',
              style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary row
            Row(
              children: [
                _StatChip(
                  label: 'total',
                  value: myTickets.length.toString(),
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                _StatChip(
                  label: 'status_open'.tr(),
                  value: openCount.toString(),
                  color: Colors.orange,
                ),
                const SizedBox(width: 8),
                _StatChip(
                  label: 'status_in_progress'.tr(),
                  value: inProgressCount.toString(),
                  color: Colors.blue,
                ),
              ],
            ),
            const SizedBox(height: 24),

            Text(
              'Quick Actions',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Dashboard cards grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.25,
              children: [
                _DashboardCard(
                  icon: Icons.add_circle_outline_rounded,
                  label: 'create_ticket'.tr(),
                  subtitle: 'Open a new support ticket',
                  color: theme.colorScheme.primary,
                  onTap: () => context.push('/create-ticket'),
                ),
                _DashboardCard(
                  icon: Icons.confirmation_number_outlined,
                  label: 'my_tickets'.tr(),
                  subtitle: '${myTickets.length} tickets total',
                  color: Colors.teal,
                  onTap: () => context.go('/tickets'),
                ),
                _DashboardCard(
                  icon: Icons.article_outlined,
                  label: 'ticket_details'.tr(),
                  subtitle: 'View & track ticket status',
                  color: Colors.indigo,
                  onTap: () => context.go('/tickets'),
                ),
                _DashboardCard(
                  icon: Icons.psychology_outlined,
                  label: 'ai_workflow'.tr(),
                  subtitle: 'Day 3 AI engineering guide',
                  color: Colors.deepPurple,
                  onTap: () => context.push('/ai-workflow'),
                ),
                _DashboardCard(
                  icon: Icons.settings_outlined,
                  label: 'settings'.tr(),
                  subtitle: 'Theme, language & more',
                  color: Colors.blueGrey,
                  onTap: () => context.go('/settings'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatChip(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: theme.colorScheme.surfaceContainerLow,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.55),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
