ƒX/// Property model representing rental properties in the database
class PropertyModel {
  final String id;
  final String title;
  final String description;
  final String location;
  final String address;
  final double latitude;
  final double longitude;
  final double pricePerNight;
  final double pricePerDay;
  final double? pricePerMonth;
  final double? leasePrice;
  final double? discountPercent;
  final PropertyType type;
  final String ownerId;
  final String ownerName;
  final String ownerAvatar;
  final List<String> images;
  final List<String> amenities;
  final int bedrooms;
  final int bathrooms;
  final int maxGuests;
  final double rating;
  final int reviewCount;
  final bool isAvailable;
  final bool isFeatured;
  final DateTime createdAt;
  final DateTime updatedAt;

  PropertyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.pricePerNight,
    required this.pricePerDay,
    this.pricePerMonth,
    this.leasePrice,
    this.discountPercent,
    required this.type,
    required this.ownerId,
    required this.ownerName,
    required this.ownerAvatar,
    required this.images,
    required this.amenities,
    required this.bedrooms,
    required this.bathrooms,
    required this.maxGuests,
    required this.rating,
    required this.reviewCount,
    required this.isAvailable,
    required this.isFeatured,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    // Safe converters to tolerate nulls and alternate types
    double toDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is num) return v.toDouble();
      if (v is String) return double.tryParse(v) ?? 0.0;
      return 0.0;
    }

    int toInt(dynamic v) {
      if (v == null) return 0;
      if (v is num) return v.toInt();
      if (v is String) return int.tryParse(v) ?? 0;
      return 0;
    }

    List<String> toStringList(dynamic v) {
      if (v == null) return <String>[];
      if (v is List) {
        return v.map((e) => e?.toString() ?? '').where((e) => e.isNotEmpty).toList();
      }
      return <String>[];
    }

    DateTime toDateTime(dynamic v) {
      if (v == null) return DateTime.now();
      if (v is DateTime) return v;
      if (v is String) {
        try { return DateTime.parse(v); } catch (_) { return DateTime.now(); }
      }
      return DateTime.now();
    }

    // Support alternate keys from mock/real APIs (MongoDB uses _id and capital first letters)
    final String id = (json['id'] ?? json['_id'] ?? '').toString();
    final String title = (json['title'] ?? json['Title'] ?? '').toString();
    final String description = (json['description'] ?? json['Description'] ?? '').toString();
    // Backend may send 'city', 'location', or 'Location' (MongoDB)
    final String location = (json['location'] ?? json['Location'] ?? json['city'] ?? '').toString();
    final String address = (json['address'] ?? json['Address'] ?? '').toString();
    final double latitude = toDouble(json['latitude'] ?? json['lat']);
    final double longitude = toDouble(json['longitude'] ?? json['lng'] ?? json['long']);
    
    // Backend sends price as either:
    // - A number: "Price": 1200 (MongoDB direct field)
    // - A nested object: "price": {"perMonth": 1200, "perDay": 40, "currency": "USD"}
    final priceObj = json['price'] ?? json['Price'];
    
    // Safely extract from nested object or use direct value
    final double pricePerNight = toDouble(
      json['pricePerNight'] ?? 
      json['nightPrice'] ?? 
      (priceObj is Map ? priceObj['perDay'] : null)
    );
    
    final double pricePerDay = toDouble(
      json['pricePerDay'] ?? 
      json['dayPrice'] ?? 
      (priceObj is Map ? priceObj['perDay'] : null) ?? 
      0
    );
    
    final double? pricePerMonth = (
      json.containsKey('pricePerMonth') || 
      json.containsKey('monthlyRent') || 
      json.containsKey('monthlyPrice') || 
      json.containsKey('Price') ||
      priceObj != null
    ) ? toDouble(
        json['pricePerMonth'] ?? 
        json['monthlyRent'] ?? 
        json['monthlyPrice'] ?? 
        json['Price'] ??  // MongoDB uses 'Price' field
        (priceObj is Map ? priceObj['perMonth'] : priceObj)
      ) : null;
    
    final double? leasePrice = (
      json.containsKey('leasePrice') || 
      json.containsKey('lease') || 
      json.containsKey('lease_amount')
    ) ? toDouble(
        json['leasePrice'] ?? 
        json['lease'] ?? 
        json['lease_amount']
      ) : null;
    final double? discountPercent = (json.containsKey('discountPercent') || json.containsKey('discount'))
        ? toDouble(json['discountPercent'] ?? json['discount'])
        : null;
    // Backend sends 'category', 'Category' (MongoDB), or frontend uses 'type' - support all
    final String typeString = (json['type'] ?? json['category'] ?? json['Category'] ?? json['Type'] ?? '').toString().toLowerCase();
    final PropertyType type = PropertyType.values.firstWhere(
      (e) => e.name == typeString,
      orElse: () => PropertyType.apartment,
    );
    final String ownerId = (json['ownerId'] ?? '').toString();
    final String ownerName = (json['ownerName'] ?? '').toString();
    final String ownerAvatar = (json['ownerAvatar'] ?? '').toString();

    // Images may come as a single 'imageUrl' or a list 'images' or 'Images' (MongoDB)
    List<String> images = toStringList(json['images'] ?? json['Images']);
    if (images.isEmpty && json['imageUrl'] != null) {
      final url = json['imageUrl'].toString();
      if (url.isNotEmpty) images = [url];
    }

    final List<String> amenities = toStringList(json['amenities']);
    final int bedrooms = toInt(json['bedrooms']);
    final int bathrooms = toInt(json['bathrooms']);
    final int maxGuests = toInt(json['maxGuests']);
    
    // Backend sends nested rating object: {avg, count}
    final ratingObj = json['rating'];
    final double rating = (ratingObj is Map) 
        ? toDouble(ratingObj['avg']) 
        : toDouble(json['rating']);
    final int reviewCount = (ratingObj is Map)
        ? toInt(ratingObj['count'])
        : toInt(json['reviewCount'] ?? json['reviews']);
    final bool isAvailable = (json['isAvailable'] is bool) ? (json['isAvailable'] as bool) : true;
    // Backend uses 'Featured' (capital F), frontend uses 'isFeatured'
    final bool isFeatured = (json['isFeatured'] is bool) 
        ? (json['isFeatured'] as bool) 
        : ((json['Featured'] is bool) ? (json['Featured'] as bool) : false);
    final DateTime createdAt = toDateTime(json['createdAt']);
    final DateTime updatedAt = toDateTime(json['updatedAt']);

    return PropertyModel(
      id: id,
      title: title,
      description: description,
      location: location,
      address: address,
      latitude: latitude,
      longitude: longitude,
      pricePerNight: pricePerNight,
      pricePerDay: pricePerDay,
      pricePerMonth: pricePerMonth,
      leasePrice: leasePrice,
      discountPercent: discountPercent,
      type: type,
      ownerId: ownerId,
      ownerName: ownerName,
      ownerAvatar: ownerAvatar,
      images: images,
      amenities: amenities,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      maxGuests: maxGuests,
      rating: rating,
      reviewCount: reviewCount,
      isAvailable: isAvailable,
      isFeatured: isFeatured,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'pricePerNight': pricePerNight,
      'pricePerDay': pricePerDay,
      if (pricePerMonth != null) 'pricePerMonth': pricePerMonth,
      if (leasePrice != null) 'leasePrice': leasePrice,
      if (discountPercent != null) 'discountPercent': discountPercent,
      'type': type.name,
      'ownerId': ownerId,
      'ownerName': ownerName,
      'ownerAvatar': ownerAvatar,
      'images': images,
      'amenities': amenities,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'maxGuests': maxGuests,
      'rating': rating,
      'reviewCount': reviewCount,
      'isAvailable': isAvailable,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  PropertyModel copyWith({
    String? id,
    String? title,
    String? description,
    String? location,
    String? address,
    double? latitude,
    double? longitude,
    double? pricePerNight,
    double? pricePerDay,
    double? pricePerMonth,
    double? leasePrice,
    double? discountPercent,
    PropertyType? type,
    String? ownerId,
    String? ownerName,
    String? ownerAvatar,
    List<String>? images,
    List<String>? amenities,
    int? bedrooms,
    int? bathrooms,
    int? maxGuests,
    double? rating,
    int? reviewCount,
    bool? isAvailable,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      pricePerNight: pricePerNight ?? this.pricePerNight,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      pricePerMonth: pricePerMonth ?? this.pricePerMonth,
      leasePrice: leasePrice ?? this.leasePrice,
      discountPercent: discountPercent ?? this.discountPercent,
      type: type ?? this.type,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      ownerAvatar: ownerAvatar ?? this.ownerAvatar,
      images: images ?? this.images,
      amenities: amenities ?? this.amenities,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      maxGuests: maxGuests ?? this.maxGuests,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isAvailable: isAvailable ?? this.isAvailable,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum PropertyType {
  apartment,
  house,
  villa,
  condo,
  studio,
  loft,
  cabin,
  cottage,
  penthouse,
  townhouse,
}

extension PropertyTypeExtension on PropertyType {
  String get displayName {
    switch (this) {
      case PropertyType.apartment:
        return 'Apartment';
      case PropertyType.house:
        return 'House';
      case PropertyType.villa:
        return 'Villa';
      case PropertyType.condo:
        return 'Condo';
      case PropertyType.studio:
        return 'Studio';
      case PropertyType.loft:
        return 'Loft';
      case PropertyType.cabin:
        return 'Cabin';
      case PropertyType.cottage:
        return 'Cottage';
      case PropertyType.penthouse:
        return 'Penthouse';
      case PropertyType.townhouse:
        return 'Townhouse';
    }
  }
}
´ *cascade08´Ω *cascade08Ω◊*cascade08◊ÿ *cascade08ÿˆ *cascade08ˆÖ*cascade08Ö» *cascade08»Ÿ*cascade08Ÿ† *cascade08†∑*cascade08∑À *cascade08ÀÂ *cascade08ÂÊ*cascade08ÊÁ *cascade08ÁÌ*cascade08ÌÓ *cascade08ÓÔ*cascade08Ô *cascade08Ú*cascade08ÚÙ *cascade08Ùı*cascade08ı˜ *cascade08˜¯*cascade08¯Ä *cascade08Ää*cascade08äè *cascade08è∂ *cascade08∂¬ *cascade08¬÷*cascade08÷⁄ *cascade08⁄ì *cascade08ì¶*cascade08¶Ê *cascade08Ê¸ *cascade08¸Ä*cascade08ÄÅ *cascade08ÅÉ*cascade08ÉÑ *cascade08Ñá*cascade08áà *cascade08àâ*cascade08âä *cascade08äç*cascade08çé *cascade08é¢*cascade08¢¶ *cascade08¶÷*cascade08÷ﬂ *cascade08ﬂË*cascade08ËÈ *cascade08ÈÍ*cascade08ÍÚ *cascade08Ú˘*cascade08˘˚ *cascade08˚¸*cascade08¸Ç *cascade08Çá*cascade08áâ *cascade08âä*cascade08äí *cascade08íö*cascade08öæ *cascade08æœ*cascade08œ’ *cascade08’ó*cascade08óΩ *cascade08Ωƒ*cascade08ƒ‹ *cascade08‹„*cascade08„Í *cascade08Í*cascade08˙ *cascade08˙Å*cascade08Åâ*cascade08âä *cascade08äí*cascade08íì*cascade08ìú*cascade08úû *cascade08û†*cascade08†° *cascade08°§*cascade08§¶ *cascade08¶≠*cascade08≠Æ*cascade08Æ≥*cascade08≥∫ *cascade08∫ø*cascade08ø„ *cascade08„Í*cascade08ÍÅ *cascade08Åà*cascade08àú *cascade08ú£*cascade08£¨ *cascade08¨¥*cascade08¥µ *cascade08µæ*cascade08æ» *cascade08»œ*cascade08œ‘ *cascade08‘€*cascade08€‹ *cascade08‹·*cascade08·„ *cascade08„Ë*cascade08Ëå *cascade08åì*cascade08ì∏ *cascade08∏ø*cascade08ø‚ *cascade08‚È*cascade08Èâ  *cascade08â ç  *cascade08ç ∑ *cascade08∑ «  *cascade08« Ã  *cascade08Ã Õ *cascade08Õ Ÿ  *cascade08Ÿ ‚ *cascade08‚ ˚  *cascade08˚ Ñ!*cascade08Ñ!õ! *cascade08õ!§!*cascade08§!∏! *cascade08∏!º! *cascade08º!˝!*cascade08˝!Ü" *cascade08Ü"é"*cascade08é"è" *cascade08è"ò"*cascade08ò"§" *cascade08§"Ø"*cascade08Ø"∑" *cascade08∑"∏"*cascade08∏"¿" *cascade08¿"≈"*cascade08≈"Ê" *cascade08Ê"Ì"*cascade08Ì"è# *cascade08è#ñ#*cascade08ñ#≤# *cascade08≤#π#*cascade08π#ﬂ# *cascade08ﬂ#‡#*cascade08‡#Ï# *cascade08Ï#ı#*cascade08ı#ã$ *cascade08ã$î$*cascade08î$•$ *cascade08•$Æ$*cascade08Æ$…$ *cascade08…$ $*cascade08 $Æ& *cascade08Æ&«&*cascade08«&Ê& *cascade08Ê&È&*cascade08È&ß' *cascade08ß'À'*cascade08À'ç+ *cascade08ç+£+*cascade08£+“+ *cascade08“+‰+*cascade08‰+Ê. *cascade08Ê.…/*cascade08…/ﬂ/ *cascade08ﬂ/£0*cascade08£0ÿ0 *cascade08ÿ0ô1*cascade08ô1∞2 *cascade08∞2˜2*cascade08˜2¨3 *cascade08¨3µ3*cascade08µ3‘3 *cascade08‘3ò4*cascade08ò4ü4 *cascade08ü4†4*cascade08†4ƒX *cascade08"(724cbb97494cd6708ff0ee991c38b88f250d758b2vfile:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/rentally/lib/core/database/models/property_model.dart:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly