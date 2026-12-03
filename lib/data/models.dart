enum DealStatus { open, locked, cancelled, collected }

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.quartier,
    this.photoUrl,
    this.organisedCount = 0,
  });

  final String id;
  final String name;
  final String email;
  final String quartier;
  final String? photoUrl;
  final int organisedCount;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'G';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  AppUser copyWith({
    String? name,
    String? quartier,
    String? photoUrl,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      email: email,
      quartier: quartier ?? this.quartier,
      photoUrl: photoUrl ?? this.photoUrl,
      organisedCount: organisedCount,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'quartier': quartier,
        'photoUrl': photoUrl,
        'organisedCount': organisedCount,
      };

  factory AppUser.fromMap(String id, Map<String, dynamic> map) => AppUser(
        id: id,
        name: map['name'] as String? ?? '',
        email: map['email'] as String? ?? '',
        quartier: map['quartier'] as String? ?? '',
        photoUrl: map['photoUrl'] as String?,
        organisedCount: (map['organisedCount'] as num?)?.toInt() ?? 0,
      );
}

class Commitment {
  const Commitment({
    required this.userId,
    required this.userName,
    required this.quantity,
    required this.paid,
    required this.collected,
  });

  final String userId;
  final String userName;
  final int quantity;
  final bool paid;
  final bool collected;

  Commitment copyWith({bool? paid, bool? collected}) => Commitment(
        userId: userId,
        userName: userName,
        quantity: quantity,
        paid: paid ?? this.paid,
        collected: collected ?? this.collected,
      );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'userName': userName,
        'quantity': quantity,
        'paid': paid,
        'collected': collected,
      };

  factory Commitment.fromMap(Map<String, dynamic> map) => Commitment(
        userId: map['userId'] as String,
        userName: map['userName'] as String? ?? '',
        quantity: (map['quantity'] as num).toInt(),
        paid: map['paid'] as bool? ?? false,
        collected: map['collected'] as bool? ?? false,
      );
}

class Deal {
  const Deal({
    required this.id,
    required this.product,
    required this.imageUrl,
    required this.wholesalePrice,
    required this.retailPrice,
    required this.minQty,
    required this.currentQty,
    required this.unit,
    required this.organiserId,
    required this.organiserName,
    required this.pickupPoint,
    required this.deadline,
    required this.status,
    required this.commitments,
  });

  final String id;
  final String product;
  final String imageUrl;
  final int wholesalePrice;
  final int retailPrice;
  final int minQty;
  final int currentQty;
  final String unit;
  final String organiserId;
  final String organiserName;
  final String pickupPoint;
  final DateTime deadline;
  final DealStatus status;
  final List<Commitment> commitments;

  double get progress => minQty == 0 ? 0 : (currentQty / minQty).clamp(0, 1);
  int get remaining => (minQty - currentQty).clamp(0, minQty);
  int get saveAmount => (retailPrice - wholesalePrice).clamp(0, retailPrice);
  bool get isOpen => status == DealStatus.open && deadline.isAfter(DateTime.now());
  bool get isOrganiserOf => false;

  Commitment? mine(String userId) {
    for (final c in commitments) {
      if (c.userId == userId) return c;
    }
    return null;
  }

  int payFor(int qty) => qty * wholesalePrice;

  Deal copyWith({
    int? currentQty,
    DealStatus? status,
    List<Commitment>? commitments,
  }) {
    return Deal(
      id: id,
      product: product,
      imageUrl: imageUrl,
      wholesalePrice: wholesalePrice,
      retailPrice: retailPrice,
      minQty: minQty,
      currentQty: currentQty ?? this.currentQty,
      unit: unit,
      organiserId: organiserId,
      organiserName: organiserName,
      pickupPoint: pickupPoint,
      deadline: deadline,
      status: status ?? this.status,
      commitments: commitments ?? this.commitments,
    );
  }

  Map<String, dynamic> toMap() => {
        'product': product,
        'imageUrl': imageUrl,
        'wholesalePrice': wholesalePrice,
        'retailPrice': retailPrice,
        'minQty': minQty,
        'currentQty': currentQty,
        'unit': unit,
        'organiserId': organiserId,
        'organiserName': organiserName,
        'pickupPoint': pickupPoint,
        'deadline': deadline.toIso8601String(),
        'status': status.name,
        'commitments': commitments.map((c) => c.toMap()).toList(),
      };

  factory Deal.fromMap(String id, Map<String, dynamic> map) => Deal(
        id: id,
        product: map['product'] as String? ?? '',
        imageUrl: map['imageUrl'] as String? ?? '',
        wholesalePrice: (map['wholesalePrice'] as num?)?.toInt() ?? 0,
        retailPrice: (map['retailPrice'] as num?)?.toInt() ?? 0,
        minQty: (map['minQty'] as num?)?.toInt() ?? 0,
        currentQty: (map['currentQty'] as num?)?.toInt() ?? 0,
        unit: map['unit'] as String? ?? 'bags',
        organiserId: map['organiserId'] as String? ?? '',
        organiserName: map['organiserName'] as String? ?? '',
        pickupPoint: map['pickupPoint'] as String? ?? '',
        deadline: DateTime.tryParse(map['deadline'] as String? ?? '') ??
            DateTime.now().add(const Duration(hours: 6)),
        status: DealStatus.values.firstWhere(
          (s) => s.name == map['status'],
          orElse: () => DealStatus.open,
        ),
        commitments: ((map['commitments'] as List?) ?? [])
            .map((e) => Commitment.fromMap(Map<String, dynamic>.from(e as Map)))
            .toList(),
      );
}

class AppNotice {
  const AppNotice({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    this.dealId,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final String? dealId;
}
