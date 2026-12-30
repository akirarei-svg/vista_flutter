import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import '../widgets/gear_artwork.dart';
import '../widgets/role_segmented_control.dart';
import 'mock_catalog.dart';

class VistaUserAccount {
  const VistaUserAccount({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.city,
    required this.role,
    this.storeName,
    this.kycApproved = true,
  });

  final String email;
  final String password;
  final String name;
  final String phone;
  final String city;
  final AccountRole role;
  final String? storeName;
  final bool kycApproved;
}

class CartEntry {
  CartEntry({
    required this.gear,
    this.qty = 1,
    this.hours = 24,
    this.discountPercent = 0,
  });

  final GearItem gear;
  int qty;
  int hours;
  int discountPercent;

  int get unitRate {
    final base24 = gear.dailyPrice;
    final raw = hours == 12 ? (base24 * 0.62).round() : base24;
    return (raw * (100 - discountPercent) / 100).round();
  }

  int get subtotal => unitRate * qty;
}

class StudioEquipmentUnit {
  StudioEquipmentUnit({
    required this.id,
    required this.name,
    required this.serialPrefix,
    required this.mountAndCategory,
    required this.rate12h,
    required this.rate24h,
    required this.deposit,
    required this.availableUnits,
    required this.totalUnits,
    required this.artwork,
  });

  final String id;
  String name;
  String serialPrefix;
  String mountAndCategory;
  int rate12h;
  int rate24h;
  int deposit;
  int availableUnits;
  int totalUnits;
  final GearArtworkType artwork;

  bool get isAvailable => availableUnits > 0;
}

class OwnerIncomingOrder {
  OwnerIncomingOrder({
    required this.id,
    required this.code,
    required this.itemName,
    required this.renterName,
    required this.paymentSummary,
    required this.status,
    required this.badgeLabel,
    required this.depositAmount,
  });

  final String id;
  final String code;
  final String itemName;
  final String renterName;
  final String paymentSummary;
  // 'waiting' | 'active' | 'return' | 'completed' | 'rejected'
  String status;
  String badgeLabel;
  final int depositAmount;
}

class StaffMember {
  const StaffMember({
    required this.name,
    required this.roleDesc,
    this.active = true,
  });

  final String name;
  final String roleDesc;
  final bool active;
}

class OwnerTransactionRecord {
  const OwnerTransactionRecord({
    required this.title,
    required this.subtitle,
    required this.amountText,
    required this.isPositive,
  });

  final String title;
  final String subtitle;
  final String amountText;
  final bool isPositive;
}

class AppNotificationItem {
  AppNotificationItem({
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.dotColor,
    this.unread = true,
  });

  final String title;
  final String body;
  final String timeAgo;
  final Color dotColor;
  bool unread;
}

class VistaAppState extends ChangeNotifier {
  VistaAppState._() {
    _seedInitialData();
  }

  static final VistaAppState instance = VistaAppState._();

  // Official demo credentials for both Renter (Penyewa) and Store Owner (Pemilik Toko)
  static const String renterDemoEmail = 'penyewa@vista.id';
  static const String renterDemoPassword = 'penyewa123';
  static const String ownerDemoEmail = 'pemilik@vista.id';
  static const String ownerDemoPassword = 'pemilik123';

  final List<VistaUserAccount> _accounts = <VistaUserAccount>[
    const VistaUserAccount(
      email: renterDemoEmail,
      password: renterDemoPassword,
      name: 'Raka Adriansyah',
      phone: '+62 812 3456 7890',
      city: 'Yogyakarta',
      role: AccountRole.penyewa,
      kycApproved: true,
    ),
    const VistaUserAccount(
      email: 'raka@vista.id',
      password: 'vista2026',
      name: 'Raka Adriansyah',
      phone: '+62 812 3456 7890',
      city: 'Yogyakarta',
      role: AccountRole.penyewa,
      kycApproved: true,
    ),
    const VistaUserAccount(
      email: ownerDemoEmail,
      password: ownerDemoPassword,
      name: 'Dimas Pratama',
      phone: '+62 812 2200 4411',
      city: 'Yogyakarta',
      role: AccountRole.pemilikToko,
      storeName: 'KinoLens Studio',
      kycApproved: true,
    ),
  ];

  VistaUserAccount? currentUser;

  // Renter dynamic state
  String kycStatus = 'Terverifikasi'; // Menunggu Unggah | Menunggu Review | Terverifikasi
  String kycNik = '3404 •••• •••• 0004';
  final List<CartEntry> cart = <CartEntry>[];
  bool cartBatteryAddon = false;
  final List<AppNotificationItem> notifications = <AppNotificationItem>[];
  final List<({String name, String address, bool isPrimary})> savedPickups = [];

  // Owner dynamic state
  String studioName = 'KinoLens Studio';
  String studioAddress = 'Jl. Kaliurang KM 6, Sleman, DIY';
  String studioHours = 'Setiap Hari · 08.00 – 21.00 WIB';
  String studioWhatsapp = '+62 812 2200 4411';
  int ownerNetBalance = 12500000;
  int ownerMonthlyRevenue = 42800000;
  final List<StudioEquipmentUnit> studioEquipment = <StudioEquipmentUnit>[];
  final List<OwnerIncomingOrder> ownerOrders = <OwnerIncomingOrder>[];
  final List<StaffMember> staffMembers = <StaffMember>[];
  final List<OwnerTransactionRecord> ownerTransactions = <OwnerTransactionRecord>[];

  void _seedInitialData() {
    cart
      ..clear()
      ..addAll([
        CartEntry(gear: VistaMockCatalog.gears[0], qty: 1, hours: 24),
        CartEntry(
          gear: VistaMockCatalog.gears[1],
          qty: 1,
          hours: 24,
          discountPercent: 10,
        ),
      ]);

    notifications
      ..clear()
      ..addAll([
        AppNotificationItem(
          title: 'Pass QR #VST-2409 Siap',
          body: 'Tunjukkan kode QR saat ambil di KinoLens Studio.',
          timeAgo: 'Baru saja',
          dotColor: VistaColors.accentTeal,
        ),
        AppNotificationItem(
          title: 'Pengingat H-1 Pengembalian',
          body: 'FE 24-105mm F4 jatuh tempo besok pukul 18.00.',
          timeAgo: '2 jam lalu',
          dotColor: VistaColors.warningInk,
        ),
        AppNotificationItem(
          title: 'KYC 1x Disetujui',
          body: 'Akunmu kini aktif untuk menyewa di semua toko mitra.',
          timeAgo: 'Kemarin',
          dotColor: VistaColors.dark,
          unread: false,
        ),
        AppNotificationItem(
          title: 'Deposit Rp 1,5jt Dikembalikan',
          body: 'Inspeksi #VST-2388 selesai tanpa denda.',
          timeAgo: '4 Des',
          dotColor: VistaColors.inkMuted,
          unread: false,
        ),
      ]);

    savedPickups
      ..clear()
      ..addAll([
        (
          name: 'KinoLens Studio · Utama',
          address: 'Jl. Kaliurang KM 6, Sleman, DIY',
          isPrimary: true,
        ),
        (
          name: 'IFRAME Kusumanegara',
          address: 'Jl. Kusumanegara No. 27, Yogyakarta',
          isPrimary: false,
        ),
      ]);

    studioEquipment
      ..clear()
      ..addAll([
        StudioEquipmentUnit(
          id: 'eq-a7rv',
          name: 'Sony Alpha 7R V',
          serialPrefix: 'SNY-A7RV',
          mountAndCategory: 'Sony E-Mount · Mirrorless',
          rate12h: 275000,
          rate24h: 450000,
          deposit: 2000000,
          availableUnits: 2,
          totalUnits: 3,
          artwork: GearArtworkType.mirrorlessCamera,
        ),
        StudioEquipmentUnit(
          id: 'eq-24105',
          name: 'FE 24-105mm F4 OSS',
          serialPrefix: 'SNY-24105',
          mountAndCategory: 'Sony E-Mount · Lensa Zoom',
          rate12h: 140000,
          rate24h: 220000,
          deposit: 1000000,
          availableUnits: 3,
          totalUnits: 4,
          artwork: GearArtworkType.zoomLens,
        ),
        StudioEquipmentUnit(
          id: 'eq-gn60',
          name: 'GN60 External Flash',
          serialPrefix: 'FLS-009',
          mountAndCategory: 'Universal · Lighting',
          rate12h: 90000,
          rate24h: 140000,
          deposit: 500000,
          availableUnits: 0,
          totalUnits: 2,
          artwork: GearArtworkType.flashUnit,
        ),
      ]);

    ownerOrders
      ..clear()
      ..addAll([
        OwnerIncomingOrder(
          id: 'ord-2411',
          code: '#VST-2411',
          itemName: 'Fujifilm X-H2',
          renterName: 'Raka A.',
          paymentSummary: 'KYC Valid · Total Rp 2,64jt (Tunai)',
          status: 'waiting',
          badgeLabel: 'Menunggu Konfirmasi',
          depositAmount: 1500000,
        ),
        OwnerIncomingOrder(
          id: 'ord-2409',
          code: '#VST-2409',
          itemName: 'Sony A7R V',
          renterName: 'Nadia P.',
          paymentSummary: 'Jatuh tempo 10.00 · Deposit Rp 2jt',
          status: 'active',
          badgeLabel: 'Sedang Disewa',
          depositAmount: 2000000,
        ),
        OwnerIncomingOrder(
          id: 'ord-2402',
          code: '#VST-2402',
          itemName: 'FE 24-105mm F4',
          renterName: 'Dimas A.',
          paymentSummary: 'Kembali hari ini · Deposit Rp 1jt',
          status: 'return',
          badgeLabel: 'Kembali Hari Ini',
          depositAmount: 1000000,
        ),
      ]);

    staffMembers
      ..clear()
      ..addAll(const [
        StaffMember(name: 'Andi Wijaya', roleDesc: 'Scan QR & Inventaris'),
        StaffMember(name: 'Sinta Dewi', roleDesc: 'Handover & Return'),
      ]);

    ownerTransactions
      ..clear()
      ..addAll(const [
        OwnerTransactionRecord(
          title: '#VST-2409 · Sony A7R V',
          subtitle: '25 Des · QRIS · Selesai',
          amountText: '+Rp 1.350.000',
          isPositive: true,
        ),
        OwnerTransactionRecord(
          title: 'Komisi Platform (8%)',
          subtitle: '25 Des · Potongan otomatis',
          amountText: '-Rp 108.000',
          isPositive: false,
        ),
        OwnerTransactionRecord(
          title: '#VST-2402 · FE 24-105mm',
          subtitle: '24 Des · Tunai · Aktif',
          amountText: '+Rp 660.000',
          isPositive: true,
        ),
        OwnerTransactionRecord(
          title: 'Pencairan ke BCA ••4821',
          subtitle: '20 Des · Disetujui Admin',
          amountText: '-Rp 10.000.000',
          isPositive: false,
        ),
        OwnerTransactionRecord(
          title: '#VST-2395 · Fujifilm X-H2',
          subtitle: '18 Des · VA BCA · Selesai',
          amountText: '+Rp 1.140.000',
          isPositive: true,
        ),
      ]);
  }

  /// Authenticates against seeded demo accounts or newly registered accounts.
  /// Returns null on wrong credentials.
  VistaUserAccount? authenticate(String email, String password) {
    final normalizedEmail = email.trim().toLowerCase();
    for (final acc in _accounts) {
      if (acc.email.toLowerCase() == normalizedEmail) {
        if (acc.password == password) {
          currentUser = acc;
          notifyListeners();
          return acc;
        }
        return null;
      }
    }
    return null;
  }

  VistaUserAccount registerAccount({
    required String name,
    required String email,
    required String phone,
    required String password,
    required AccountRole role,
  }) {
    final normalized = email.trim().toLowerCase();
    _accounts.removeWhere((a) => a.email.toLowerCase() == normalized);
    final acc = VistaUserAccount(
      email: normalized,
      password: password,
      name: name.trim().isEmpty ? 'Pengguna Vista' : name.trim(),
      phone: phone.trim().isEmpty ? '+62 812 3456 7890' : phone.trim(),
      city: 'Yogyakarta',
      role: role,
      storeName: role == AccountRole.pemilikToko ? studioName : null,
      kycApproved: true,
    );
    _accounts.add(acc);
    currentUser = acc;
    notifyListeners();
    return acc;
  }

  int get cartItemCount => cart.fold<int>(0, (sum, e) => sum + e.qty);

  int get cartSubtotal {
    final base = cart.fold<int>(0, (sum, e) => sum + e.subtotal);
    return base + (cartBatteryAddon ? 65000 : 0);
  }

  int get cartBundleDiscount {
    return cart.fold<int>(0, (sum, e) {
      if (e.discountPercent <= 0) return sum;
      final full = e.gear.dailyPrice * e.qty;
      return sum + (full - e.subtotal);
    });
  }

  int get cartDeposit => cart.isEmpty ? 0 : 2000000;

  int get cartGrandTotal => cartSubtotal + cartDeposit;

  void addToCart(GearItem gear, {int hours = 24}) {
    final existing = cart.where((e) => e.gear.id == gear.id).firstOrNull;
    if (existing != null) {
      existing.qty += 1;
      existing.hours = hours;
    } else {
      final hasDiscount = cart.isNotEmpty;
      cart.add(
        CartEntry(
          gear: gear,
          qty: 1,
          hours: hours,
          discountPercent: hasDiscount ? 10 : 0,
        ),
      );
    }
    notifyListeners();
  }

  void updateCartQty(String gearId, int delta) {
    final idx = cart.indexWhere((e) => e.gear.id == gearId);
    if (idx == -1) return;
    cart[idx].qty += delta;
    if (cart[idx].qty <= 0) {
      cart.removeAt(idx);
    }
    notifyListeners();
  }

  void toggleBatteryAddon() {
    cartBatteryAddon = !cartBatteryAddon;
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (final n in notifications) {
      n.unread = false;
    }
    notifyListeners();
  }

  void submitKyc(String nik) {
    kycNik = nik;
    kycStatus = 'Terverifikasi';
    notifyListeners();
  }

  void addStudioEquipment(StudioEquipmentUnit unit) {
    final idx = studioEquipment.indexWhere((e) => e.id == unit.id);
    if (idx >= 0) {
      studioEquipment[idx] = unit;
    } else {
      studioEquipment.insert(0, unit);
    }
    notifyListeners();
  }

  void updateOrderStatus(String orderId, String newStatus, String badge) {
    final idx = ownerOrders.indexWhere((o) => o.id == orderId);
    if (idx >= 0) {
      ownerOrders[idx].status = newStatus;
      ownerOrders[idx].badgeLabel = badge;
      notifyListeners();
    }
  }

  void requestPayout(int amount) {
    if (amount <= 0 || amount > ownerNetBalance) return;
    ownerNetBalance -= amount;
    ownerTransactions.insert(
      0,
      OwnerTransactionRecord(
        title: 'Pencairan ke BCA ••4821',
        subtitle: 'Hari ini · Diproses Admin',
        amountText: '-${formatRupiah(amount)}',
        isPositive: false,
      ),
    );
    notifyListeners();
  }

  void addStaffMember(String name, String roleDesc) {
    staffMembers.add(StaffMember(name: name, roleDesc: roleDesc));
    notifyListeners();
  }

  static String formatRupiah(int amount) {
    final s = amount.abs().toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      final revIndex = s.length - i;
      if (i > 0 && revIndex % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return amount < 0 ? '-Rp $buf' : 'Rp $buf';
  }
}
