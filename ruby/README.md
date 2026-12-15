# Movie Lookup API - Ruby Gem

Movie Lookup returns the record of a film from its title, IMDb id or APIVerve id: release year and date, runtime, genres, countries, languages, director and cast. Paid plans add writers, producers, composer, cinematographer, editor, studios, distributors, awards, box office, budget, filming locations, franchise links and a 0-100 movie rating with acclaim and popularity scores. Covers about 450,000 films and filmed works: features, animation, documentaries, shorts, TV films, music videos and more.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_movielookup'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_movielookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_movielookup'

# Initialize the client
client = APIVerve::Movielookup::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  title: "Inception",
  year: 2010,
  imdb: "tt1375666",
  id: "fm_c2ui8qx5",
  limit: 1,
  cast: true
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ title: "Inception", year: 2010, imdb: "tt1375666", id: "fm_c2ui8qx5", limit: 1, cast: true })
  puts response["data"]
rescue APIVerve::Movielookup::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Movielookup::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Movielookup::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/movielookup?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/movielookup?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/movielookup?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
