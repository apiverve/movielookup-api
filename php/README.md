# Movie Lookup API - PHP Package

Movie Lookup returns the record of a film from its title, IMDb id or APIVerve id: release year and date, runtime, genres, countries, languages, director and cast. Paid plans add writers, producers, composer, cinematographer, editor, studios, distributors, awards, box office, budget, filming locations, franchise links and a 0-100 movie rating with acclaim and popularity scores. Covers about 450,000 films and filmed works: features, animation, documentaries, shorts, TV films, music videos and more.

## Installation

Install via Composer:

```bash
composer require apiverve/movielookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Movielookup\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'title' => 'Inception',
    'year' => 2010,
    'imdb' => 'tt1375666',
    'id' => 'fm_c2ui8qx5',
    'limit' => 1,
    'cast' => true
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Movielookup\Client;
use APIVerve\Movielookup\Exceptions\APIException;
use APIVerve\Movielookup\Exceptions\ValidationException;

try {
    $response = $client->execute(['title' => 'Inception', 'year' => 2010, 'imdb' => 'tt1375666', 'id' => 'fm_c2ui8qx5', 'limit' => 1, 'cast' => true]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "Inception",
    "count": 1,
    "movies": [
      {
        "id": "fm_c2ui8qx5",
        "title": "Inception",
        "originalTitle": "Inception",
        "year": 2010,
        "releaseDate": "2010-07-08",
        "type": "film",
        "runtimeMinutes": 148,
        "description": "2010 film directed by Christopher Nolan",
        "genres": [
          "drama",
          "action",
          "adventure",
          "science fiction",
          "heist",
          "mystery",
          "thriller",
          "science fiction action"
        ],
        "countries": [
          "United States",
          "United Kingdom"
        ],
        "languages": [
          "French",
          "English",
          "Japanese"
        ],
        "directors": [
          "Christopher Nolan"
        ],
        "cast": [
          "Leonardo DiCaprio",
          "Ken Watanabe",
          "Joseph Gordon-Levitt",
          "Marion Cotillard",
          "Elliot Page"
        ],
        "castTotal": 21,
        "writers": [
          "Christopher Nolan"
        ],
        "producers": [
          "Christopher Nolan",
          "Emma Thomas"
        ],
        "composers": [
          "Hans Zimmer"
        ],
        "cinematographers": [
          "Wally Pfister"
        ],
        "editors": [
          "Lee Smith"
        ],
        "productionCompanies": [
          "Warner Bros. Entertainment",
          "Legendary Pictures",
          "Syncopy Inc.",
          "Warner Bros. Pictures"
        ],
        "distributors": [
          "Netflix",
          "InterCom"
        ],
        "originalNetworks": [],
        "contentRating": "PG-13",
        "basedOn": null,
        "series": {
          "partOf": null,
          "follows": null,
          "followedBy": null
        },
        "awards": {
          "won": 7,
          "nominations": 8,
          "notable": [
            "Academy Award for Best Cinematography",
            "Academy Award for Best Visual Effects",
            "Academy Award for Best Sound Editing",
            "Academy Award for Best Sound",
            "Hugo Award for Best Dramatic Presentation, Long Form",
            "Saturn Award for Best Science Fiction Film",
            "National Board of Review: Top Ten Films"
          ]
        },
        "boxOfficeUsd": 836848102,
        "budgetUsd": 160000000,
        "filmingLocations": [
          "Japan",
          "Paris",
          "California",
          "Morocco",
          "Tokyo",
          "Alberta",
          "Tangier",
          "University College London",
          "pont de Bir-Hakeim",
          "Malibu",
          "Farnborough Airport",
          "Palais Galliera",
          "Commodore Schuyler F. Heim Bridge",
          "Fortress Mountain Resort",
          "RAF Cardington"
        ],
        "settings": [
          "Los Angeles",
          "Paris",
          "Australia"
        ],
        "scores": {
          "rating": 85,
          "confidence": "high",
          "acclaim": 99,
          "popularity": 99
        },
        "ids": {
          "imdb": "tt1375666",
          "tmdb": "27205"
        }
      }
    ],
    "dataAsOf": "2026-11-22"
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/movielookup?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/movielookup?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/movielookup?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
