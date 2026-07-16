import '../domain/ticket_model.dart';

class TicketRepository {
  final List<Ticket> _tickets = [];

  TicketRepository() {
    // Seed with initial realistic tickets
    _tickets.addAll([
      Ticket(
        id: 'TCK-001',
        title: 'VPN Connection Failure',
        description: 'Unable to connect to the corporate network via VPN. Getting timeout error 803.',
        category: TicketCategory.network,
        priority: TicketPriority.high,
        createdDate: DateTime.now().subtract(const Duration(hours: 4)),
        status: TicketStatus.open,
        creatorId: 'emp_01',
      ),
      Ticket(
        id: 'TCK-002',
        title: 'Laptop Screen Flickering',
        description: 'The laptop display screen starts flickering intermittently after 30 minutes of usage.',
        category: TicketCategory.hardware,
        priority: TicketPriority.medium,
        createdDate: DateTime.now().subtract(const Duration(days: 1)),
        status: TicketStatus.inProgress,
        creatorId: 'emp_01',
        assigneeName: 'Alex IT Support',
      ),
      Ticket(
        id: 'TCK-003',
        title: 'GitHub Organization Invite',
        description: 'Need access to the company GitHub repository workspace to complete development sprint.',
        category: TicketCategory.account,
        priority: TicketPriority.low,
        createdDate: DateTime.now().subtract(const Duration(days: 3)),
        status: TicketStatus.resolved,
        creatorId: 'emp_02',
        assigneeName: 'Alex IT Support',
      ),
      Ticket(
        id: 'TCK-004',
        title: 'AutoCAD License Expired',
        description: 'The AutoCAD engineering design software states the license key has expired.',
        category: TicketCategory.software,
        priority: TicketPriority.medium,
        createdDate: DateTime.now().subtract(const Duration(days: 5)),
        status: TicketStatus.closed,
        creatorId: 'emp_01',
        assigneeName: 'Sarah System Admin',
      ),
    ]);
  }

  List<Ticket> getAll() => List.unmodifiable(_tickets);

  void add(Ticket ticket) {
    _tickets.add(ticket);
  }

  void updateStatus(String ticketId, TicketStatus status) {
    final index = _tickets.indexWhere((t) => t.id == ticketId);
    if (index != -1) {
      _tickets[index] = _tickets[index].copyWith(
        status: status,
        assigneeName: _tickets[index].assigneeName ?? 'IT Admin',
      );
    }
  }
}
