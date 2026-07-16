import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../auth/presentation/auth_provider.dart';
import '../../auth/domain/user_model.dart';
import '../domain/ticket_model.dart';
import 'tickets_provider.dart';

class TicketDetailsScreen extends ConsumerWidget {
  final String ticketId;

  const TicketDetailsScreen({
    super.key,
    required this.ticketId,
  });

  Color _getStatusColor(TicketStatus status, ThemeData theme) {
    switch (status) {
      case TicketStatus.open:
        return theme.colorScheme.primary;
      case TicketStatus.inProgress:
        return Colors.orange;
      case TicketStatus.resolved:
        return Colors.green;
      case TicketStatus.closed:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(TicketPriority priority) {
    switch (priority) {
      case TicketPriority.low:
        return Colors.green;
      case TicketPriority.medium:
        return Colors.blue;
      case TicketPriority.high:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tickets = ref.watch(ticketsListProvider);
    final ticket = tickets.firstWhere(
      (t) => t.id == ticketId,
      orElse: () => Ticket(
        id: '',
        title: 'Not Found',
        description: 'Ticket not found.',
        category: TicketCategory.other,
        priority: TicketPriority.low,
        createdDate: DateTime.now(),
        status: TicketStatus.closed,
        creatorId: '',
      ),
    );

    if (ticket.id.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(child: Text('no_tickets_found'.tr())),
      );
    }

    final authState = ref.watch(authProvider);
    final user = authState.user;
    final isAdmin = user?.role == UserRole.admin;
    final statusColor = _getStatusColor(ticket.status, theme);
    final priorityColor = _getPriorityColor(ticket.priority);

    return Scaffold(
      appBar: AppBar(
        title: Text('ticket_details'.tr()),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 700),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Info Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              ticket.id,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            Text(
                              DateFormat.yMMMd(context.locale.languageCode).format(ticket.createdDate),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface.withOpacity(0.5),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 32.0),
                        
                        // Ticket Title
                        Text(
                          ticket.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16.0),

                        // Badges Row
                        Wrap(
                          spacing: 12.0,
                          runSpacing: 8.0,
                          children: [
                            // Category Badge
                            _DetailBadge(
                              label: 'category'.tr(),
                              value: ticket.category.translationKey.tr(),
                              icon: Icons.category_outlined,
                            ),
                            // Priority Badge
                            _DetailBadge(
                              label: 'priority'.tr(),
                              value: ticket.priority.translationKey.tr(),
                              color: priorityColor,
                              icon: Icons.priority_high_outlined,
                            ),
                            // Status Badge
                            _DetailBadge(
                              label: 'status'.tr(),
                              value: ticket.status.translationKey.tr(),
                              color: statusColor,
                              icon: Icons.info_outline,
                            ),
                          ],
                        ),
                        const Divider(height: 40.0),

                        // Ticket Description
                        Text(
                          'description'.tr(),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          ticket.description,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            height: 1.5,
                            color: theme.colorScheme.onSurface.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 24.0),

                        // Assignee/Tech Support Info
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: theme.colorScheme.surfaceContainerHighest,
                              radius: 20,
                              child: Icon(Icons.support, color: theme.colorScheme.primary, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'assignee'.tr(),
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurface.withOpacity(0.5),
                                  ),
                                ),
                                Text(
                                  ticket.assigneeName ?? 'unassigned'.tr(),
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Admin Status Action Card
                if (isAdmin) ...[
                  const SizedBox(height: 16.0),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'update_status'.tr(),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              // If screens are too narrow, render vertical, otherwise horizontal
                              final showVertical = constraints.maxWidth < 500;
                              
                              if (showVertical) {
                                return Column(
                                  children: TicketStatus.values.map((status) {
                                    final isSelected = ticket.status == status;
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 8.0),
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          backgroundColor: isSelected ? _getStatusColor(status, theme) : null,
                                          foregroundColor: isSelected ? Colors.white : null,
                                          side: BorderSide(
                                            color: _getStatusColor(status, theme),
                                          ),
                                        ),
                                        onPressed: () {
                                          ref.read(ticketsListProvider.notifier).updateTicketStatus(ticket.id, status);
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('ticket_updated_success'.tr()),
                                              backgroundColor: Colors.green,
                                            ),
                                          );
                                        },
                                        child: Text(status.translationKey.tr()),
                                      ),
                                    );
                                  }).toList(),
                                );
                              }
                              
                              return SegmentedButton<TicketStatus>(
                                segments: TicketStatus.values.map((status) {
                                  return ButtonSegment<TicketStatus>(
                                    value: status,
                                    label: Text(status.translationKey.tr()),
                                  );
                                }).toList(),
                                selected: {ticket.status},
                                onSelectionChanged: (newSelection) {
                                  ref.read(ticketsListProvider.notifier).updateTicketStatus(ticket.id, newSelection.first);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('ticket_updated_success'.tr()),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailBadge extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final IconData icon;

  const _DetailBadge({
    required this.label,
    required this.value,
    this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: color != null ? color!.withOpacity(0.08) : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: color != null ? color!.withOpacity(0.24) : theme.colorScheme.outline.withOpacity(0.12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: color ?? theme.colorScheme.onSurface.withOpacity(0.6),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: color ?? theme.colorScheme.onSurface.withOpacity(0.4),
                ),
              ),
              Text(
                value,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color ?? theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
