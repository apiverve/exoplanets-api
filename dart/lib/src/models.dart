/// Response models for the Exoplanets API.

/// API Response wrapper.
class ExoplanetsResponse {
  final String status;
  final dynamic error;
  final ExoplanetsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  ExoplanetsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory ExoplanetsResponse.fromJson(Map<String, dynamic> json) => ExoplanetsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? ExoplanetsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Exoplanets API.

class ExoplanetsData {
  String? query;
  num? count;
  num? returned;
  List<ExoplanetsDataPlanetsItem>? planets;
  String? dataAsOf;

  ExoplanetsData({
    this.query,
    this.count,
    this.returned,
    this.planets,
    this.dataAsOf,
  });

  factory ExoplanetsData.fromJson(Map<String, dynamic> json) => ExoplanetsData(
      query: json['query'],
      count: json['count'],
      returned: json['returned'],
      planets: (json['planets'] as List?)?.map((e) => ExoplanetsDataPlanetsItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'],
    );
}

class ExoplanetsDataPlanetsItem {
  String? name;
  String? hostName;
  String? letter;
  String? discoveryMethod;
  num? discoveryYear;
  String? discoveryFacility;
  String? discoveryTelescope;
  bool? discoveredFromSpace;
  bool? controversial;
  bool? transits;
  num? orbitalPeriodDays;
  num? semiMajorAxisAu;
  num? eccentricity;
  num? inclinationDeg;
  num? radiusEarth;
  num? radiusJupiter;
  num? massEarth;
  num? massJupiter;
  String? massSource;
  num? densityGcm3;
  num? equilibriumTempK;
  num? insolationEarth;
  num? transitDurationHours;
  num? ra;
  num? dec;
  num? distanceParsecs;
  num? vMagnitude;
  String? planetType;
  bool? inHabitableZone;
  num? distanceLightYears;
  ExoplanetsDataPlanetsItemStar? star;
  ExoplanetsDataPlanetsItemSystem? system;

  ExoplanetsDataPlanetsItem({
    this.name,
    this.hostName,
    this.letter,
    this.discoveryMethod,
    this.discoveryYear,
    this.discoveryFacility,
    this.discoveryTelescope,
    this.discoveredFromSpace,
    this.controversial,
    this.transits,
    this.orbitalPeriodDays,
    this.semiMajorAxisAu,
    this.eccentricity,
    this.inclinationDeg,
    this.radiusEarth,
    this.radiusJupiter,
    this.massEarth,
    this.massJupiter,
    this.massSource,
    this.densityGcm3,
    this.equilibriumTempK,
    this.insolationEarth,
    this.transitDurationHours,
    this.ra,
    this.dec,
    this.distanceParsecs,
    this.vMagnitude,
    this.planetType,
    this.inHabitableZone,
    this.distanceLightYears,
    this.star,
    this.system,
  });

  factory ExoplanetsDataPlanetsItem.fromJson(Map<String, dynamic> json) => ExoplanetsDataPlanetsItem(
      name: json['name'],
      hostName: json['hostName'],
      letter: json['letter'],
      discoveryMethod: json['discoveryMethod'],
      discoveryYear: json['discoveryYear'],
      discoveryFacility: json['discoveryFacility'],
      discoveryTelescope: json['discoveryTelescope'],
      discoveredFromSpace: json['discoveredFromSpace'],
      controversial: json['controversial'],
      transits: json['transits'],
      orbitalPeriodDays: json['orbitalPeriodDays'],
      semiMajorAxisAu: json['semiMajorAxisAu'],
      eccentricity: json['eccentricity'],
      inclinationDeg: json['inclinationDeg'],
      radiusEarth: json['radiusEarth'],
      radiusJupiter: json['radiusJupiter'],
      massEarth: json['massEarth'],
      massJupiter: json['massJupiter'],
      massSource: json['massSource'],
      densityGcm3: json['densityGcm3'],
      equilibriumTempK: json['equilibriumTempK'],
      insolationEarth: json['insolationEarth'],
      transitDurationHours: json['transitDurationHours'],
      ra: json['ra'],
      dec: json['dec'],
      distanceParsecs: json['distanceParsecs'],
      vMagnitude: json['vMagnitude'],
      planetType: json['planetType'],
      inHabitableZone: json['inHabitableZone'],
      distanceLightYears: json['distanceLightYears'],
      star: json['star'] != null ? ExoplanetsDataPlanetsItemStar.fromJson(json['star']) : null,
      system: json['system'] != null ? ExoplanetsDataPlanetsItemSystem.fromJson(json['system']) : null,
    );
}

class ExoplanetsDataPlanetsItemStar {
  String? name;
  String? spectralType;
  num? temperatureK;
  num? radiusSun;
  num? massSun;
  num? metallicity;
  num? luminosityLogSun;
  num? ageGyr;
  num? surfaceGravityLog;

  ExoplanetsDataPlanetsItemStar({
    this.name,
    this.spectralType,
    this.temperatureK,
    this.radiusSun,
    this.massSun,
    this.metallicity,
    this.luminosityLogSun,
    this.ageGyr,
    this.surfaceGravityLog,
  });

  factory ExoplanetsDataPlanetsItemStar.fromJson(Map<String, dynamic> json) => ExoplanetsDataPlanetsItemStar(
      name: json['name'],
      spectralType: json['spectralType'],
      temperatureK: json['temperatureK'],
      radiusSun: json['radiusSun'],
      massSun: json['massSun'],
      metallicity: json['metallicity'],
      luminosityLogSun: json['luminosityLogSun'],
      ageGyr: json['ageGyr'],
      surfaceGravityLog: json['surfaceGravityLog'],
    );
}

class ExoplanetsDataPlanetsItemSystem {
  num? starCount;
  num? planetCount;
  num? moonCount;
  bool? circumbinary;

  ExoplanetsDataPlanetsItemSystem({
    this.starCount,
    this.planetCount,
    this.moonCount,
    this.circumbinary,
  });

  factory ExoplanetsDataPlanetsItemSystem.fromJson(Map<String, dynamic> json) => ExoplanetsDataPlanetsItemSystem(
      starCount: json['starCount'],
      planetCount: json['planetCount'],
      moonCount: json['moonCount'],
      circumbinary: json['circumbinary'],
    );
}

class ExoplanetsRequest {
  String? name;
  String? host;
  String? method;
  int? year;
  String? type;
  bool? habitable;
  int? limit;

  ExoplanetsRequest({
    this.name,
    this.host,
    this.method,
    this.year,
    this.type,
    this.habitable,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (host != null) 'host': host,
      if (method != null) 'method': method,
      if (year != null) 'year': year,
      if (type != null) 'type': type,
      if (habitable != null) 'habitable': habitable,
      if (limit != null) 'limit': limit,
    };
}
