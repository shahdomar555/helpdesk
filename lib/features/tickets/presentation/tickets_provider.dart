import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/ticket_model.dart';
import '../data/ticket_repository.dart';

final ticketRepositoryProvider = Provider<TicketRepository>((ref) {
  return TicketRepository();
});

class TicketsNotifier extends StateNotifier<List<Ticket>> {
  final TicketRepository _repo;

  TicketsNotifier(this._repo) : super(_repo.getAll());

  void addTicket({
    required String title,
    required String description,
    required TicketCategory category,
    required TicketPriority priority,
    required String creatorId,
  }) {
    final newTicket = Ticket(
      id: 'TCK-${state.length + 101}',
      title: title,
      description: description,
      category: category,
      priority: priority,
      createdDate: DateTime.now(),
      status: TicketStatus.open,
      creatorId: creatorId,
    );

    _repo.add(newTicket);
    state = _repo.getAll();
  }

  void updateTicketStatus(String ticketId, TicketStatus status) {
    _repo.updateStatus(ticketId, status);
    state = _repo.getAll();
  }
}

final ticketsListProvider = StateNotifierProvider<TicketsNotifier, List<Ticket>>((ref) {
  final repo = ref.watch(ticketRepositoryProvider);
  return TicketsNotifier(repo);
});

// Search & Filter Providers
final searchQueryProvider = StateProvider<String>((ref) => '');
final statusFilterProvider = StateProvider<TicketStatus?>((ref) => null);
final categoryFilterProvider = StateProvider<TicketCategory?>((ref) => null);

// Filtered Tickets provider for current user role
final filteredTicketsProvider = Provider<List<Ticket>>((ref) {
  final tickets = ref.watch(ticketsListProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final selectedStatus = ref.watch(statusFilterProvider);
  final selectedCategory = ref.watch(categoryFilterProvider);

  return tickets.where((t) {
    // Match search query
    final matchesQuery = query.isEmpty ||
        t.id.toLowerCase().contains(query) ||
        t.title.toLowerCase().contains(query) ||
        t.description.toLowerCase().contains(query);

    // Match status
    final matchesStatus = selectedStatus == null || t.status == selectedStatus;

    // Match category
    final matchesCategory = selectedCategory == null || t.category == selectedCategory;

    return matchesQuery && matchesStatus && matchesCategory;
  }).toList();
});
