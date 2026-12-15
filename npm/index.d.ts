declare module '@apiverve/movielookup' {
  export interface movielookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface movielookupResponse {
    status: string;
    error: string | null;
    data: MovieLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface MovieLookupData {
      query:    null | string;
      count:    number | null;
      movies:   Movie[];
      dataAsOf: Date | null;
  }
  
  interface Movie {
      id:                  null | string;
      title:               null | string;
      originalTitle:       null | string;
      year:                number | null;
      releaseDate:         Date | null;
      type:                null | string;
      runtimeMinutes:      number | null;
      description:         null | string;
      genres:              (null | string)[];
      countries:           (null | string)[];
      languages:           (null | string)[];
      directors:           (null | string)[];
      cast:                (null | string)[];
      castTotal:           number | null;
      writers:             (null | string)[];
      producers:           (null | string)[];
      composers:           (null | string)[];
      cinematographers:    (null | string)[];
      editors:             (null | string)[];
      productionCompanies: (null | string)[];
      distributors:        (null | string)[];
      originalNetworks:    any[];
      contentRating:       null | string;
      basedOn:             null;
      series:              Series;
      awards:              Awards;
      boxOfficeUsd:        number | null;
      budgetUsd:           number | null;
      filmingLocations:    (null | string)[];
      settings:            (null | string)[];
      scores:              Scores;
      ids:                 IDS;
  }
  
  interface Awards {
      won:         number | null;
      nominations: number | null;
      notable:     (null | string)[];
  }
  
  interface IDS {
      imdb: null | string;
      tmdb: null | string;
  }
  
  interface Scores {
      rating:     number | null;
      confidence: null | string;
      acclaim:    number | null;
      popularity: number | null;
  }
  
  interface Series {
      partOf:     null;
      follows:    null;
      followedBy: null;
  }

  export default class movielookupWrapper {
    constructor(options: movielookupOptions);

    execute(callback: (error: any, data: movielookupResponse | null) => void): Promise<movielookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: movielookupResponse | null) => void): Promise<movielookupResponse>;
    execute(query?: Record<string, any>): Promise<movielookupResponse>;
  }
}
