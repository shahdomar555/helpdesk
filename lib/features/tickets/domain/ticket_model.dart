enum TicketCategory {
  software,
  hardware,
  network,
  account,
  other;

  String get translationKey {
    switch (this) {
      case TicketCategory.software:
        return 'category_software';
      case TicketCategory.hardware:
        return 'category_hardware';
      case TicketCategory.network:
        return 'category_network';
      case TicketCategory.account:
        return 'category_account';
      case TicketCategory.other:
        return 'category_other';
    }
  }

  static TicketCategory fromString(String val) {
    return TicketCategory.values.firstWhere(
      (e) => e.name == val.toLowerCase(),
      orElse: () => TicketCategory.other,
    );
  }
}

enum TicketPriority {
  low,
  medium,
  high;

  String get translationKey {
    switch (this) {
      case TicketPriority.low:
        return 'priority_low';
      case TicketPriority.medium:
        return 'priority_medium';
      case TicketPriority.high:
        return 'priority_high';
    }
  }

  static TicketPriority fromString(String val) {
    return TicketPriority.values.firstWhere(
      (e) => e.name == val.toLowerCase(),
      orElse: () => TicketPriority.low,
    );
  }
}

enum TicketStatus {
  open,
  inProgress,
  resolved,
  closed;

  String get translationKey {
    switch (this) {
      case TicketStatus.open:
        return 'status_open';
      case TicketStatus.inProgress:
        return 'status_in_progress';
      case TicketStatus.resolved:
        return 'status_resolved';
      case TicketStatus.closed:
        return 'status_closed';
    }
  }

  static TicketStatus fromString(String val) {
    return TicketStatus.values.firstWhere(
      (e) => e.name == val || e.name.toLowerCase() == val.toLowerCase(),
      orElse: () => TicketStatus.open,
    );
  }
}

class Ticket {
  final String id;
  final String title;
  final String description;
  final TicketCategory category;
  final TicketPriority priority;
  final DateTime createdDate;
  final TicketStatus status;
  final String creatorId; // Employee ID
  final String? assigneeName;

  Ticket({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.createdDate,
    required this.status,
    required this.creatorId,
    this.assigneeName,
  });

  Ticket copyWith({
    String? id,
    String? title,
    String? description,
    TicketCategory? category,
    TicketPriority? priority,
    DateTime? createdDate,
    TicketStatus? status,
    String? creatorId,
    String? assigneeName,
  }) {
    return Ticket(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      createdDate: createdDate ?? this.createdDate,
      status: status ?? this.status,
      creatorId: creatorId ?? this.creatorId,
      assigneeName: assigneeName ?? this.assigneeName,
    );
  }
}
