import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../auth/presentation/auth_provider.dart';
import '../domain/ticket_model.dart';
import 'tickets_provider.dart';

class CreateTicketScreen extends ConsumerStatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  ConsumerState<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends ConsumerState<CreateTicketScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  TicketCategory _selectedCategory = TicketCategory.software;
  TicketPriority _selectedPriority = TicketPriority.low;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final currentUser = ref.read(authProvider).user;
    if (currentUser == null) return;

    ref.read(ticketsListProvider.notifier).addTicket(
          title: _titleController.text.trim(),
          description: _descController.text.trim(),
          category: _selectedCategory,
          priority: _selectedPriority,
          creatorId: currentUser.id,
        );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('ticket_created_success'.tr()),
        backgroundColor: Colors.green,
      ),
    );

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('create_ticket'.tr()),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.all(16.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'create_ticket'.tr(),
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20.0),

                      // Title Field
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          labelText: 'title'.tr(),
                          hintText: 'Enter ticket title',
                          prefixIcon: const Icon(Icons.title_outlined),
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return 'validation_required'.tr();
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16.0),

                      // Description Field
                      TextFormField(
                        controller: _descController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          labelText: 'description'.tr(),
                          hintText: 'Describe your issue in detail',
                          alignLabelWithHint: true,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(bottom: 60.0),
                            child: Icon(Icons.description_outlined),
                          ),
                        ),
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return 'validation_required'.tr();
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16.0),

                      // Category Dropdown
                      DropdownButtonFormField<TicketCategory>(
                        value: _selectedCategory,
                        decoration: InputDecoration(
                          labelText: 'category'.tr(),
                          prefixIcon: const Icon(Icons.category_outlined),
                        ),
                        items: TicketCategory.values.map((category) {
                          return DropdownMenuItem<TicketCategory>(
                            value: category,
                            child: Text(category.translationKey.tr()),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _selectedCategory = val);
                          }
                        },
                      ),
                      const SizedBox(height: 16.0),

                      // Priority Dropdown
                      DropdownButtonFormField<TicketPriority>(
                        value: _selectedPriority,
                        decoration: InputDecoration(
                          labelText: 'priority'.tr(),
                          prefixIcon: const Icon(Icons.priority_high_outlined),
                        ),
                        items: TicketPriority.values.map((priority) {
                          return DropdownMenuItem<TicketPriority>(
                            value: priority,
                            child: Text(priority.translationKey.tr()),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _selectedPriority = val);
                          }
                        },
                      ),
                      const SizedBox(height: 24.0),

                      // Submit Button
                      ElevatedButton(
                        onPressed: _submitForm,
                        child: Text('submit'.tr()),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
