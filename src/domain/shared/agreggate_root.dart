import 'domain_event.dart';
import 'entity.dart';

abstract class AggregateRoot extends Entity {
  AggregateRoot({
    super.id,
  });
  final List<DomainEvent> _domainEvents = [];

  List<DomainEvent> get domainEvents => List.unmodifiable(_domainEvents);

  void addDomainEvent(DomainEvent event) {
    _domainEvents.add(event);
  }

  void clearDomainEvents() {
    _domainEvents.clear();
  }
}
