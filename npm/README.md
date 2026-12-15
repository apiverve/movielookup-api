# Movie Lookup API

Movie Lookup returns the record of a film from its title, IMDb id or APIVerve id: release year and date, runtime, genres, countries, languages, director and cast. Paid plans add writers, producers, composer, cinematographer, editor, studios, distributors, awards, box office, budget, filming locations, franchise links and a 0-100 movie rating with acclaim and popularity scores. Covers about 450,000 films and filmed works: features, animation, documentaries, shorts, TV films, music videos and more.

[![npm version](https://img.shields.io/npm/v/@apiverve/movielookup.svg)](https://www.npmjs.com/package/@apiverve/movielookup)

This is a JavaScript wrapper for the [Movie Lookup API](https://apiverve.com/marketplace/movielookup?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/movielookup
```

Using yarn:
```shell
yarn add @apiverve/movielookup
```

---

## Configuration

Before using the Movie Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Movie Lookup API documentation is found here: [https://docs.apiverve.com/ref/movielookup](https://docs.apiverve.com/ref/movielookup?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const movielookupAPI = require('@apiverve/movielookup');
const api = new movielookupAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  title: "Inception",
  year: 2010,
  imdb: "tt1375666",
  id: "fm_c2ui8qx5",
  limit: 1,
  cast: false
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  title: "Inception",
  year: 2010,
  imdb: "tt1375666",
  id: "fm_c2ui8qx5",
  limit: 1,
  cast: false
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  title: "Inception",
  year: 2010,
  imdb: "tt1375666",
  id: "fm_c2ui8qx5",
  limit: 1,
  cast: false
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
