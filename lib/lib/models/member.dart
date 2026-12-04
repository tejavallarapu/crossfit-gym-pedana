
class GymMember {
  final String id;
  final String name;
  final String phone;
  final double monthlyFee;
  final DateTime joiningDate;
  final DateTime dueDate;
  final bool isPaid;

  const GymMember({
    required this.id,
    required this.name,
    required this.phone,
    required this.monthlyFee,
    required this.joiningDate,
    required this.dueDate,
    this.isPaid = false,
  });

  GymMember copyWith({
    String? name,
    String? phone,
    double? monthlyFee,
    DateTime? dueDate,
    bool? isPaid,
  }) {
    return GymMember(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      monthlyFee: monthlyFee ?? this.monthlyFee,
      joiningDate: joiningDate,
      dueDate: dueDate ?? this.dueDate,
      isPaid: isPaid ?? this.isPaid,
    );
  }
}
