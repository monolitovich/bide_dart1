class Order {
  final int? id;
  final int customerId;
  final String orderDate;
  final String status;

  Order({
    this.id,
    required this.customerId,
    required this.orderDate,
    this.status = 'New',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer_id': customerId,
      'order_date': orderDate,
      'status': status,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as int?,
      customerId: map['customer_id'] as int,
      orderDate: map['order_date'] as String,
      status: map['status'] as String,
    );
  }
}