import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../data/mock_catalog.dart';
import '../widgets/gear_artwork.dart';

class VistaRemoteRental {
  const VistaRemoteRental({
    required this.id,
    required this.bookingCode,
    required this.storeName,
    required this.city,
    required this.renterName,
    required this.itemName,
    required this.category,
    required this.status,
    required this.grossAmount,
    required this.commissionAmount,
    required this.depositAmount,
    required this.startedAgo,
    required this.durationLabel,
    this.rootCause,
  });

  final String id;
  final String bookingCode;
  final String storeName;
  final String city;
  final String renterName;
  final String itemName;
  final String category;
  final String status;
  final int grossAmount;
  final int commissionAmount;
  final int depositAmount;
  final String startedAgo;
  final String durationLabel;
  final String? rootCause;

  factory VistaRemoteRental.fromJson(Map<String, dynamic> json) {
    return VistaRemoteRental(
      id: (json['id'] ?? '').toString(),
      bookingCode: (json['booking_code'] ?? '').toString(),
      storeName: (json['store_name'] ?? '').toString(),
      city: (json['city'] ?? 'Yogyakarta').toString(),
      renterName: (json['renter_name'] ?? '').toString(),
      itemName: (json['item_name'] ?? '').toString(),
      category: (json['category'] ?? 'Kamera').toString(),
      status: (json['status'] ?? 'ACTIVE').toString(),
      grossAmount: (json['gross_amount'] as num?)?.toInt() ?? 0,
      commissionAmount: (json['commission_amount'] as num?)?.toInt() ?? 0,
      depositAmount: (json['deposit_amount'] as num?)?.toInt() ?? 0,
      startedAgo: (json['started_ago'] ?? '').toString(),
      durationLabel: (json['duration_label'] ?? '1 hari').toString(),
      rootCause: json['root_cause']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_code': bookingCode,
      'store_name': storeName,
      'city': city,
      'renter_name': renterName,
      'item_name': itemName,
      'category': category,
      'status': status,
      'gross_amount': grossAmount,
      'commission_amount': commissionAmount,
      'deposit_amount': depositAmount,
      'started_ago': startedAgo,
      'duration_label': durationLabel,
      'root_cause': rootCause,
    };
  }
}

class VistaApiService {
  VistaApiService({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        baseUrl = baseUrl ?? defaultBaseUrl;

  final http.Client _client;
  final String baseUrl;

  static const String _definedBaseUrl = String.fromEnvironment(
    'VISTA_API_URL',
    defaultValue: '',
  );

  static String get defaultBaseUrl {
    if (_definedBaseUrl.isNotEmpty) {
      return _definedBaseUrl;
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/api/v1';
    }
    return 'http://127.0.0.1:8000/api/v1';
  }

  Map<String, String> get _jsonHeaders => const {
        'Accept': 'application/json',
        'Content-Type': 'application/json; charset=UTF-8',
      };

  Future<List<RentalStore>> fetchVerifiedStores({String? city}) async {
    final uri = Uri.parse('$baseUrl/stores').replace(
      queryParameters:
          (city != null && city.isNotEmpty) ? {'city': city} : null,
    );
    final response = await _client
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 4));

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat mitra (${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (body['data'] as List<dynamic>).cast<Map<String, dynamic>>();
    return items.asMap().entries.map((entry) {
      final idx = entry.key;
      final row = entry.value;
      return RentalStore(
        id: (row['id'] ?? 'store-$idx').toString(),
        name: (row['name'] ?? '').toString(),
        rating: (row['rating'] ?? '4,8').toString(),
        distanceLabel: '${(1.2 + idx * 0.9).toStringAsFixed(1).replaceAll('.', ',')} km',
        unitCount: (row['unit_count'] as num?)?.toInt() ?? 0,
        area: (row['city'] ?? 'Yogyakarta').toString(),
        artwork: idx.isEven
            ? StoreArtworkType.kinoLens
            : StoreArtworkType.apertureLab,
        verified: row['verified'] == true,
      );
    }).toList();
  }

  Future<List<VistaRemoteRental>> fetchRentals({String? renter}) async {
    final uri = Uri.parse('$baseUrl/rentals').replace(
      queryParameters:
          (renter != null && renter.isNotEmpty) ? {'renter': renter} : null,
    );
    final response = await _client
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 4));

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat transaksi (${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (body['data'] as List<dynamic>).cast<Map<String, dynamic>>();
    return items.map(VistaRemoteRental.fromJson).toList();
  }

  Future<VistaRemoteRental> createRental({
    required String storeName,
    required String itemName,
    required String category,
    required String renterName,
    required String city,
    required int grossAmount,
    String durationLabel = '1 hari',
  }) async {
    final response = await _client
        .post(
          Uri.parse('$baseUrl/rentals'),
          headers: _jsonHeaders,
          body: jsonEncode({
            'store_name': storeName,
            'item_name': itemName,
            'category': category,
            'renter_name': renterName,
            'city': city,
            'gross_amount': grossAmount,
            'duration_label': durationLabel,
          }),
        )
        .timeout(const Duration(seconds: 5));

    if (response.statusCode != 201) {
      throw Exception('Gagal membuat pesanan (${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return VistaRemoteRental.fromJson(body['data'] as Map<String, dynamic>);
  }

  Future<void> markReturned(String trxCode) async {
    final response = await _client
        .post(
          Uri.parse('$baseUrl/rentals/${Uri.encodeComponent(trxCode)}/return'),
          headers: _jsonHeaders,
        )
        .timeout(const Duration(seconds: 5));

    if (response.statusCode != 200) {
      throw Exception('Gagal konfirmasi pengembalian (${response.statusCode})');
    }
  }

  Future<void> submitKyc({
    required String renterName,
    required String email,
    required String phone,
    String city = 'Yogyakarta',
  }) async {
    final response = await _client
        .post(
          Uri.parse('$baseUrl/kyc'),
          headers: _jsonHeaders,
          body: jsonEncode({
            'renter_name': renterName,
            'email': email,
            'phone': phone,
            'city': city,
            'id_card_type': 'KTP',
          }),
        )
        .timeout(const Duration(seconds: 5));

    if (response.statusCode != 201) {
      throw Exception('Gagal kirim KYC (${response.statusCode})');
    }
  }

  Future<void> registerPartner({
    required String ownerName,
    required String whatsapp,
    String city = 'Yogyakarta',
  }) async {
    final response = await _client
        .post(
          Uri.parse('$baseUrl/partners/register'),
          headers: _jsonHeaders,
          body: jsonEncode({
            'owner_name': ownerName,
            'whatsapp': whatsapp,
            'city': city,
          }),
        )
        .timeout(const Duration(seconds: 5));

    if (response.statusCode != 201) {
      throw Exception('Gagal daftar mitra (${response.statusCode})');
    }
  }
}
