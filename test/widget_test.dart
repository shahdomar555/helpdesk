import 'package:flutter_test/flutter_test.dart';
import 'package:help_desk/features/tickets/data/ticket_repository.dart';
import 'package:help_desk/features/tickets/domain/ticket_model.dart';

void main() {
  group('TicketRepository Tests', () {
    late TicketRepository repository;

    setUp(() {
      repository = TicketRepository();
    });

    test('should initialize with seeded tickets', () {
      final tickets = repository.getAll();
      expect(tickets.length, equals(4));
      expect(tickets[0].id, equals('TCK-001'));
      expect(tickets[0].title, equals('VPN Connection Failure'));
    });

    test('should add ticket correctly', () {
      final newTicket = Ticket(
        id: 'TCK-999',
        title: 'Printer Issue',
        description: 'Office printer is jamming constantly.',
        category: TicketCategory.hardware,
        priority: TicketPriority.low,
        createdDate: DateTime.now(),
        status: TicketStatus.open,
        creatorId: 'emp_01',
      );

      repository.add(newTicket);
      final tickets = repository.getAll();
      
      expect(tickets.length, equals(5));
      expect(tickets.last.id, equals('TCK-999'));
    });

    test('should update status correctly', () {
      repository.updateStatus('TCK-001', TicketStatus.resolved);
      final tickets = repository.getAll();
      
      final updated = tickets.firstWhere((t) => t.id == 'TCK-001');
      expect(updated.status, equals(TicketStatus.resolved));
      expect(updated.assigneeName, equals('IT Admin'));
    });
  });
}
