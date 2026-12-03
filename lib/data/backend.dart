import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../firebase_options.dart';
import 'models.dart';

class AppException implements Exception {
  AppException(this.message);
  final String message;
  @override
  String toString() => message;
}

abstract class GuhuzaBackend {
  Stream<AppUser?> authState();
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String quartier,
  });
  Future<void> signIn({required String email, required String password});
  Future<void> signOut();
  Future<void> changePassword({
    required String current,
    required String next,
  });
  Future<void> updateProfile(AppUser user);

  Stream<List<Deal>> watchDeals();
  Stream<Deal?> watchDeal(String id);
  Stream<List<AppNotice>> watchNotices(String userId);
  Future<String> createDeal(Deal draft);
  Future<void> joinDeal({
    required String dealId,
    required AppUser user,
    required int quantity,
  });
  Future<void> markPaid(String dealId, String userId);
  Future<void> markCollected(String dealId, String userId);
  Future<void> notifyJoiners(String dealId, String message);
}

class MemoryBackend implements GuhuzaBackend {
  MemoryBackend() {
    _seed();
  }

  final _uuid = const Uuid();
  final _auth = StreamController<AppUser?>.broadcast();
  final _deals = StreamController<List<Deal>>.broadcast();
  final _notices = StreamController<List<AppNotice>>.broadcast();
  final Map<String, String> _passwords = {};
  final Map<String, AppUser> _users = {};
  final Map<String, Deal> _dealMap = {};
  final Map<String, List<AppNotice>> _noticeMap = {};
  AppUser? _current;

  void _seed() {
    const aline = AppUser(
      id: 'u-aline',
      name: 'Aline Uwase',
      email: 'aline@guhuza.rw',
      quartier: 'Nyamirambo',
    );
    const jonathan = AppUser(
      id: 'u-jonathan',
      name: 'Jonathan Mukunzi',
      email: 'jonathan@auca.ac.rw',
      quartier: 'Kimironko',
    );
    _users[aline.id] = aline;
    _users[jonathan.id] = jonathan;
    _passwords[aline.email] = 'password1';
    _passwords[jonathan.email] = 'password1';

    final now = DateTime.now();
    void addDeal(Deal d) => _dealMap[d.id] = d;

    addDeal(
      Deal(
        id: 'd-rice',
        product: '25kg Premium Rice',
        imageUrl:
            'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=1200',
        wholesalePrice: 18500,
        retailPrice: 28000,
        minQty: 25,
        currentQty: 18,
        unit: 'bags',
        organiserId: aline.id,
        organiserName: aline.name,
        pickupPoint: 'Nyamirambo market gate',
        deadline: now.add(const Duration(hours: 6, minutes: 12)),
        status: DealStatus.open,
        commitments: const [
          Commitment(
            userId: 'u-aline',
            userName: 'Aline Uwase',
            quantity: 2,
            paid: true,
            collected: false,
          ),
          Commitment(
            userId: 'u-patrick',
            userName: 'Patrick Niyonzima',
            quantity: 1,
            paid: false,
            collected: false,
          ),
          Commitment(
            userId: 'u-diane',
            userName: 'Diane Iradukunda',
            quantity: 3,
            paid: true,
            collected: false,
          ),
          Commitment(
            userId: 'u-jonathan',
            userName: 'Jonathan Mukunzi',
            quantity: 2,
            paid: false,
            collected: false,
          ),
        ],
      ),
    );
    addDeal(
      Deal(
        id: 'd-oil',
        product: 'Cooking oil 5L',
        imageUrl:
            'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=1200',
        wholesalePrice: 9800,
        retailPrice: 13000,
        minQty: 20,
        currentQty: 16,
        unit: 'jerrycans',
        organiserId: aline.id,
        organiserName: aline.name,
        pickupPoint: 'Kimironko market',
        deadline: now.add(const Duration(hours: 11)),
        status: DealStatus.open,
        commitments: const [
          Commitment(
            userId: 'u-aline',
            userName: 'Aline Uwase',
            quantity: 4,
            paid: true,
            collected: false,
          ),
          Commitment(
            userId: 'u-jonathan',
            userName: 'Jonathan Mukunzi',
            quantity: 2,
            paid: false,
            collected: false,
          ),
          Commitment(
            userId: 'u-diane',
            userName: 'Diane Iradukunda',
            quantity: 2,
            paid: true,
            collected: false,
          ),
        ],
      ),
    );
    addDeal(
      Deal(
        id: 'd-sugar',
        product: 'Sugar 50kg',
        imageUrl:
            'https://images.unsplash.com/photo-1516684669134-de6f7c473a2a?w=1200',
        wholesalePrice: 42000,
        retailPrice: 51000,
        minQty: 10,
        currentQty: 4,
        unit: 'bags',
        organiserId: 'u-patrick',
        organiserName: 'Patrick Niyonzima',
        pickupPoint: 'Gisozi',
        deadline: now.subtract(const Duration(hours: 1)),
        status: DealStatus.cancelled,
        commitments: const [],
      ),
    );
    addDeal(
      Deal(
        id: 'd-soap',
        product: 'Bar soap carton',
        imageUrl:
            'https://images.unsplash.com/photo-1584305574647-0cc949ae5b67?w=1200',
        wholesalePrice: 12400,
        retailPrice: 16000,
        minQty: 12,
        currentQty: 9,
        unit: 'cartons',
        organiserId: jonathan.id,
        organiserName: jonathan.name,
        pickupPoint: 'Kimironko market',
        deadline: now.add(const Duration(days: 2)),
        status: DealStatus.open,
        commitments: const [
          Commitment(
            userId: 'u-jonathan',
            userName: 'Jonathan Mukunzi',
            quantity: 3,
            paid: false,
            collected: false,
          ),
          Commitment(
            userId: 'u-aline',
            userName: 'Aline Uwase',
            quantity: 2,
            paid: true,
            collected: false,
          ),
        ],
      ),
    );
    addDeal(
      Deal(
        id: 'd-beans',
        product: 'Dried beans 25kg',
        imageUrl:
            'https://images.unsplash.com/photo-1515542622106-78bda8ba0e5b?w=1200',
        wholesalePrice: 22000,
        retailPrice: 27500,
        minQty: 15,
        currentQty: 11,
        unit: 'bags',
        organiserId: aline.id,
        organiserName: aline.name,
        pickupPoint: 'Nyamirambo market gate',
        deadline: now.add(const Duration(hours: 30)),
        status: DealStatus.open,
        commitments: const [
          Commitment(
            userId: 'u-diane',
            userName: 'Diane Iradukunda',
            quantity: 2,
            paid: false,
            collected: false,
          ),
        ],
      ),
    );
    addDeal(
      Deal(
        id: 'd-flour',
        product: 'Maize flour 25kg',
        imageUrl:
            'https://images.unsplash.com/photo-1574323347407-f5e1ad6d049b?w=1200',
        wholesalePrice: 14500,
        retailPrice: 19000,
        minQty: 20,
        currentQty: 20,
        unit: 'bags',
        organiserId: aline.id,
        organiserName: aline.name,
        pickupPoint: 'Gisozi',
        deadline: now.add(const Duration(hours: 4)),
        status: DealStatus.locked,
        commitments: const [
          Commitment(
            userId: 'u-jonathan',
            userName: 'Jonathan Mukunzi',
            quantity: 2,
            paid: true,
            collected: false,
          ),
          Commitment(
            userId: 'u-aline',
            userName: 'Aline Uwase',
            quantity: 4,
            paid: true,
            collected: false,
          ),
        ],
      ),
    );
    addDeal(
      Deal(
        id: 'd-milk',
        product: 'Fresh milk crate',
        imageUrl:
            'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=1200',
        wholesalePrice: 8500,
        retailPrice: 11000,
        minQty: 18,
        currentQty: 7,
        unit: 'crates',
        organiserId: 'u-patrick',
        organiserName: 'Patrick Niyonzima',
        pickupPoint: 'Remera',
        deadline: now.add(const Duration(hours: 20)),
        status: DealStatus.open,
        commitments: const [],
      ),
    );
  }

  void _emitDeals() {
    if (!_deals.isClosed) {
      _deals.add(_dealMap.values.toList()
        ..sort((a, b) => a.deadline.compareTo(b.deadline)));
    }
  }

  void _emitAuth() {
    if (!_auth.isClosed) _auth.add(_current);
  }

  void _emitNotices() {
    if (!_notices.isClosed) {
      _notices.add(_noticeMap[_current?.id] ?? const []);
    }
  }

  Deal _applyDeadline(Deal deal) {
    if (deal.status == DealStatus.open && deal.deadline.isBefore(DateTime.now())) {
      final closed = deal.copyWith(status: DealStatus.cancelled);
      _dealMap[deal.id] = closed;
      return closed;
    }
    return deal;
  }

  @override
  Stream<AppUser?> authState() async* {
    yield _current;
    yield* _auth.stream;
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String quartier,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (_users.values.any((u) => u.email == email.trim().toLowerCase())) {
      throw AppException('An account already uses that email.');
    }
    final user = AppUser(
      id: _uuid.v4(),
      name: name.trim(),
      email: email.trim().toLowerCase(),
      quartier: quartier.trim(),
    );
    _users[user.id] = user;
    _passwords[user.email] = password;
    _current = user;
    _emitAuth();
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final user = _users.values
        .cast<AppUser?>()
        .firstWhere(
          (u) => u!.email == email.trim().toLowerCase(),
          orElse: () => null,
        );
    if (user == null || _passwords[user.email] != password) {
      throw AppException('Email or password is not correct.');
    }
    _current = user;
    _emitAuth();
    _emitNotices();
  }

  @override
  Future<void> signOut() async {
    _current = null;
    _emitAuth();
  }

  @override
  Future<void> changePassword({
    required String current,
    required String next,
  }) async {
    final user = _current;
    if (user == null) throw AppException('Sign in first.');
    if (_passwords[user.email] != current) {
      throw AppException('Current password is not correct.');
    }
    _passwords[user.email] = next;
  }

  @override
  Future<void> updateProfile(AppUser user) async {
    _users[user.id] = user;
    if (_current?.id == user.id) {
      _current = user;
      _emitAuth();
    }
  }

  @override
  Stream<List<Deal>> watchDeals() async* {
    yield _dealMap.values.map(_applyDeadline).toList();
    yield* _deals.stream;
  }

  @override
  Stream<Deal?> watchDeal(String id) {
    return watchDeals().map((all) {
      for (final d in all) {
        if (d.id == id) return _applyDeadline(d);
      }
      return null;
    });
  }

  @override
  Stream<List<AppNotice>> watchNotices(String userId) async* {
    yield _noticeMap[userId] ?? const [];
    yield* _notices.stream;
  }

  @override
  Future<String> createDeal(Deal draft) async {
    _dealMap[draft.id] = draft;
    _emitDeals();
    return draft.id;
  }

  @override
  Future<void> joinDeal({
    required String dealId,
    required AppUser user,
    required int quantity,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    var deal = _dealMap[dealId];
    if (deal == null) throw AppException('Dilu not found.');
    deal = _applyDeadline(deal);
    if (deal.status != DealStatus.open) {
      throw AppException(
        deal.status == DealStatus.cancelled
            ? 'The deadline passed. The dilu cancelled.'
            : 'This dilu is already locked.',
      );
    }
    if (quantity < 1) throw AppException('Choose at least 1.');
    if (deal.mine(user.id) != null) {
      throw AppException('You already joined this dilu.');
    }

    final nextCommitments = [
      ...deal.commitments,
      Commitment(
        userId: user.id,
        userName: user.name,
        quantity: quantity,
        paid: false,
        collected: false,
      ),
    ];
    final nextQty = deal.currentQty + quantity;
    final locked = nextQty >= deal.minQty;
    _dealMap[dealId] = deal.copyWith(
      currentQty: nextQty,
      commitments: nextCommitments,
      status: locked ? DealStatus.locked : DealStatus.open,
    );
    _pushNotice(
      user.id,
      title: locked ? 'Deal locked' : 'Joined',
      body: locked
          ? '${deal.product} hit ${deal.minQty}. Pay RWF ${deal.payFor(quantity)}.'
          : 'You committed $quantity ${deal.unit} of ${deal.product}.',
      dealId: dealId,
    );
    if (locked) {
      for (final c in nextCommitments) {
        _pushNotice(
          c.userId,
          title: 'Deal locked',
          body:
              '${deal.product} hit ${deal.minQty} ${deal.unit}. Pay the exact wholesale amount.',
          dealId: dealId,
        );
      }
    }
    _emitDeals();
  }

  @override
  Future<void> markPaid(String dealId, String userId) async {
    _patchCommitment(dealId, userId, paid: true);
  }

  @override
  Future<void> markCollected(String dealId, String userId) async {
    _patchCommitment(dealId, userId, collected: true);
  }

  void _patchCommitment(
    String dealId,
    String userId, {
    bool? paid,
    bool? collected,
  }) {
    final deal = _dealMap[dealId];
    if (deal == null) return;
    final next = deal.commitments
        .map(
          (c) => c.userId == userId
              ? c.copyWith(paid: paid, collected: collected)
              : c,
        )
        .toList();
    var status = deal.status;
    if (next.isNotEmpty && next.every((c) => c.collected)) {
      status = DealStatus.collected;
    }
    _dealMap[dealId] = deal.copyWith(commitments: next, status: status);
    _emitDeals();
  }

  @override
  Future<void> notifyJoiners(String dealId, String message) async {
    final deal = _dealMap[dealId];
    if (deal == null) return;
    for (final c in deal.commitments) {
      _pushNotice(c.userId, title: deal.product, body: message, dealId: dealId);
    }
  }

  void _pushNotice(
    String userId, {
    required String title,
    required String body,
    String? dealId,
  }) {
    final list = [...(_noticeMap[userId] ?? const <AppNotice>[])];
    list.insert(
      0,
      AppNotice(
        id: _uuid.v4(),
        title: title,
        body: body,
        createdAt: DateTime.now(),
        dealId: dealId,
      ),
    );
    _noticeMap[userId] = list;
    if (_current?.id == userId) _emitNotices();
  }
}

class FirebaseBackend implements GuhuzaBackend {
  FirebaseBackend(this._auth, this._db);
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _users => _db.collection('users');
  CollectionReference<Map<String, dynamic>> get _deals => _db.collection('deals');

  @override
  Stream<AppUser?> authState() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      final doc = await _users.doc(user.uid).get();
      if (!doc.exists) {
        return AppUser(
          id: user.uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
          quartier: '',
        );
      }
      return AppUser.fromMap(user.uid, doc.data()!);
    });
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String quartier,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await cred.user?.updateDisplayName(name);
    final user = AppUser(
      id: cred.user!.uid,
      name: name.trim(),
      email: email.trim().toLowerCase(),
      quartier: quartier.trim(),
    );
    await _users.doc(user.id).set(user.toMap());
  }

  @override
  Future<void> signIn({required String email, required String password}) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  @override
  Future<void> signOut() => _auth.signOut();

  @override
  Future<void> changePassword({
    required String current,
    required String next,
  }) async {
    final user = _auth.currentUser;
    if (user?.email == null) throw AppException('Sign in first.');
    final cred = EmailAuthProvider.credential(
      email: user!.email!,
      password: current,
    );
    await user.reauthenticateWithCredential(cred);
    await user.updatePassword(next);
  }

  @override
  Future<void> updateProfile(AppUser user) {
    return _users.doc(user.id).set(user.toMap(), SetOptions(merge: true));
  }

  @override
  Stream<List<Deal>> watchDeals() {
    return _deals.snapshots().map((snap) {
      return snap.docs.map((d) => Deal.fromMap(d.id, d.data())).toList();
    });
  }

  @override
  Stream<Deal?> watchDeal(String id) {
    return _deals.doc(id).snapshots().map((doc) {
      if (!doc.exists) return null;
      return Deal.fromMap(doc.id, doc.data()!);
    });
  }

  @override
  Stream<List<AppNotice>> watchNotices(String userId) {
    return _users
        .doc(userId)
        .collection('notifications')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map(
                (d) => AppNotice(
                  id: d.id,
                  title: d['title'] as String? ?? '',
                  body: d['body'] as String? ?? '',
                  createdAt:
                      DateTime.tryParse(d['createdAt'] as String? ?? '') ??
                          DateTime.now(),
                  dealId: d['dealId'] as String?,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<String> createDeal(Deal draft) async {
    await _deals.doc(draft.id).set(draft.toMap());
    return draft.id;
  }

  @override
  Future<void> joinDeal({
    required String dealId,
    required AppUser user,
    required int quantity,
  }) async {
    await _db.runTransaction((tx) async {
      final ref = _deals.doc(dealId);
      final snap = await tx.get(ref);
      if (!snap.exists) throw AppException('Dilu not found.');
      var deal = Deal.fromMap(snap.id, snap.data()!);
      if (deal.deadline.isBefore(DateTime.now()) && deal.status == DealStatus.open) {
        tx.update(ref, {'status': DealStatus.cancelled.name});
        throw AppException('The deadline passed. The dilu cancelled.');
      }
      if (deal.status != DealStatus.open) {
        throw AppException('This dilu is already locked.');
      }
      if (deal.mine(user.id) != null) {
        throw AppException('You already joined this dilu.');
      }
      if (quantity < 1) throw AppException('Choose at least 1.');
      final nextQty = deal.currentQty + quantity;
      final locked = nextQty >= deal.minQty;
      final commitments = [
        ...deal.commitments.map((c) => c.toMap()),
        Commitment(
          userId: user.id,
          userName: user.name,
          quantity: quantity,
          paid: false,
          collected: false,
        ).toMap(),
      ];
      tx.update(ref, {
        'currentQty': nextQty,
        'commitments': commitments,
        'status': (locked ? DealStatus.locked : DealStatus.open).name,
      });
    });
  }

  @override
  Future<void> markPaid(String dealId, String userId) =>
      _patchCommitment(dealId, userId, paid: true);

  @override
  Future<void> markCollected(String dealId, String userId) =>
      _patchCommitment(dealId, userId, collected: true);

  Future<void> _patchCommitment(
    String dealId,
    String userId, {
    bool? paid,
    bool? collected,
  }) async {
    await _db.runTransaction((tx) async {
      final ref = _deals.doc(dealId);
      final snap = await tx.get(ref);
      if (!snap.exists) return;
      final deal = Deal.fromMap(snap.id, snap.data()!);
      final next = deal.commitments
          .map(
            (c) => c.userId == userId
                ? c.copyWith(paid: paid, collected: collected)
                : c,
          )
          .toList();
      tx.update(ref, {
        'commitments': next.map((c) => c.toMap()).toList(),
        if (next.isNotEmpty && next.every((c) => c.collected))
          'status': DealStatus.collected.name,
      });
    });
  }

  @override
  Future<void> notifyJoiners(String dealId, String message) async {
    final snap = await _deals.doc(dealId).get();
    if (!snap.exists) return;
    final deal = Deal.fromMap(snap.id, snap.data()!);
    final batch = _db.batch();
    for (final c in deal.commitments) {
      final ref = _users.doc(c.userId).collection('notifications').doc();
      batch.set(ref, {
        'title': deal.product,
        'body': message,
        'createdAt': DateTime.now().toIso8601String(),
        'dealId': dealId,
      });
    }
    await batch.commit();
  }
}

Future<GuhuzaBackend> createBackend() async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    return FirebaseBackend(FirebaseAuth.instance, FirebaseFirestore.instance);
  } catch (e) {
    if (kDebugMode) {
      debugPrint('Firebase not configured yet, using live in-memory backend: $e');
    }
    return MemoryBackend();
  }
}
