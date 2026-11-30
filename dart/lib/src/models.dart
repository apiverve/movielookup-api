/// Response models for the Movie Lookup API.

/// API Response wrapper.
class MovielookupResponse {
  final String status;
  final dynamic error;
  final MovielookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  MovielookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory MovielookupResponse.fromJson(Map<String, dynamic> json) => MovielookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? MovielookupData.fromJson(json['data']) : null,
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

/// Response data for the Movie Lookup API.

class MovielookupData {
  String? query;
  num? count;
  List<MovielookupDataMoviesItem>? movies;
  String? dataAsOf;

  MovielookupData({
    this.query,
    this.count,
    this.movies,
    this.dataAsOf,
  });

  factory MovielookupData.fromJson(Map<String, dynamic> json) => MovielookupData(
      query: json['query'],
      count: json['count'],
      movies: (json['movies'] as List?)?.map((e) => MovielookupDataMoviesItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'],
    );
}

class MovielookupDataMoviesItem {
  String? title;
  String? originalTitle;
  num? year;
  String? releaseDate;
  String? type;
  num? runtimeMinutes;
  String? description;
  List<String>? genres;
  List<String>? countries;
  List<String>? languages;
  List<String>? directors;
  List<String>? cast;
  num? castTotal;
  List<String>? writers;
  List<String>? producers;
  List<String>? composers;
  List<String>? cinematographers;
  List<String>? editors;
  List<String>? productionCompanies;
  List<String>? distributors;
  List<dynamic>? originalNetworks;
  String? contentRating;
  dynamic basedOn;
  MovielookupDataMoviesItemSeries? series;
  MovielookupDataMoviesItemAwards? awards;
  num? boxOfficeUsd;
  num? budgetUsd;
  List<String>? filmingLocations;
  List<String>? settings;
  MovielookupDataMoviesItemScores? scores;
  MovielookupDataMoviesItemIds? ids;

  MovielookupDataMoviesItem({
    this.title,
    this.originalTitle,
    this.year,
    this.releaseDate,
    this.type,
    this.runtimeMinutes,
    this.description,
    this.genres,
    this.countries,
    this.languages,
    this.directors,
    this.cast,
    this.castTotal,
    this.writers,
    this.producers,
    this.composers,
    this.cinematographers,
    this.editors,
    this.productionCompanies,
    this.distributors,
    this.originalNetworks,
    this.contentRating,
    this.basedOn,
    this.series,
    this.awards,
    this.boxOfficeUsd,
    this.budgetUsd,
    this.filmingLocations,
    this.settings,
    this.scores,
    this.ids,
  });

  factory MovielookupDataMoviesItem.fromJson(Map<String, dynamic> json) => MovielookupDataMoviesItem(
      title: json['title'],
      originalTitle: json['originalTitle'],
      year: json['year'],
      releaseDate: json['releaseDate'],
      type: json['type'],
      runtimeMinutes: json['runtimeMinutes'],
      description: json['description'],
      genres: (json['genres'] as List?)?.cast<String>(),
      countries: (json['countries'] as List?)?.cast<String>(),
      languages: (json['languages'] as List?)?.cast<String>(),
      directors: (json['directors'] as List?)?.cast<String>(),
      cast: (json['cast'] as List?)?.cast<String>(),
      castTotal: json['castTotal'],
      writers: (json['writers'] as List?)?.cast<String>(),
      producers: (json['producers'] as List?)?.cast<String>(),
      composers: (json['composers'] as List?)?.cast<String>(),
      cinematographers: (json['cinematographers'] as List?)?.cast<String>(),
      editors: (json['editors'] as List?)?.cast<String>(),
      productionCompanies: (json['productionCompanies'] as List?)?.cast<String>(),
      distributors: (json['distributors'] as List?)?.cast<String>(),
      originalNetworks: (json['originalNetworks'] as List?)?.cast<dynamic>(),
      contentRating: json['contentRating'],
      basedOn: json['basedOn'],
      series: json['series'] != null ? MovielookupDataMoviesItemSeries.fromJson(json['series']) : null,
      awards: json['awards'] != null ? MovielookupDataMoviesItemAwards.fromJson(json['awards']) : null,
      boxOfficeUsd: json['boxOfficeUsd'],
      budgetUsd: json['budgetUsd'],
      filmingLocations: (json['filmingLocations'] as List?)?.cast<String>(),
      settings: (json['settings'] as List?)?.cast<String>(),
      scores: json['scores'] != null ? MovielookupDataMoviesItemScores.fromJson(json['scores']) : null,
      ids: json['ids'] != null ? MovielookupDataMoviesItemIds.fromJson(json['ids']) : null,
    );
}

class MovielookupDataMoviesItemSeries {
  dynamic partOf;
  dynamic follows;
  dynamic followedBy;

  MovielookupDataMoviesItemSeries({
    this.partOf,
    this.follows,
    this.followedBy,
  });

  factory MovielookupDataMoviesItemSeries.fromJson(Map<String, dynamic> json) => MovielookupDataMoviesItemSeries(
      partOf: json['partOf'],
      follows: json['follows'],
      followedBy: json['followedBy'],
    );
}

class MovielookupDataMoviesItemAwards {
  num? won;
  num? nominations;
  List<String>? notable;

  MovielookupDataMoviesItemAwards({
    this.won,
    this.nominations,
    this.notable,
  });

  factory MovielookupDataMoviesItemAwards.fromJson(Map<String, dynamic> json) => MovielookupDataMoviesItemAwards(
      won: json['won'],
      nominations: json['nominations'],
      notable: (json['notable'] as List?)?.cast<String>(),
    );
}

class MovielookupDataMoviesItemScores {
  num? rating;
  String? confidence;
  num? acclaim;
  num? popularity;

  MovielookupDataMoviesItemScores({
    this.rating,
    this.confidence,
    this.acclaim,
    this.popularity,
  });

  factory MovielookupDataMoviesItemScores.fromJson(Map<String, dynamic> json) => MovielookupDataMoviesItemScores(
      rating: json['rating'],
      confidence: json['confidence'],
      acclaim: json['acclaim'],
      popularity: json['popularity'],
    );
}

class MovielookupDataMoviesItemIds {
  String? imdb;
  String? tmdb;
  String? wikidata;

  MovielookupDataMoviesItemIds({
    this.imdb,
    this.tmdb,
    this.wikidata,
  });

  factory MovielookupDataMoviesItemIds.fromJson(Map<String, dynamic> json) => MovielookupDataMoviesItemIds(
      imdb: json['imdb'],
      tmdb: json['tmdb'],
      wikidata: json['wikidata'],
    );
}

class MovielookupRequest {
  String? title;
  int? year;
  String? imdb;
  String? id;
  int? limit;
  bool? cast;

  MovielookupRequest({
    this.title,
    this.year,
    this.imdb,
    this.id,
    this.limit,
    this.cast,
  });

  Map<String, dynamic> toJson() => {
      if (title != null) 'title': title,
      if (year != null) 'year': year,
      if (imdb != null) 'imdb': imdb,
      if (id != null) 'id': id,
      if (limit != null) 'limit': limit,
      if (cast != null) 'cast': cast,
    };
}
