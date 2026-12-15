Movie Lookup API
============

Movie Lookup returns the record of a film from its title, IMDb id or APIVerve id: release year and date, runtime, genres, countries, languages, director and cast. Paid plans add writers, producers, composer, cinematographer, editor, studios, distributors, awards, box office, budget, filming locations, franchise links and a 0-100 movie rating with acclaim and popularity scores. Covers about 450,000 films and filmed works: features, animation, documentaries, shorts, TV films, music videos and more.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.MovieLookup.svg)](https://www.nuget.org/packages/APIVerve.API.MovieLookup)

This is a .NET wrapper for the [Movie Lookup API](https://apiverve.com/marketplace/movielookup?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.MovieLookup
```

Using the Package Manager:
```
nuget install APIVerve.API.MovieLookup
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.MovieLookup
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.MovieLookup"
5. Click on the APIVerve.API.MovieLookup package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Movie Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.MovieLookup;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MovieLookupQueryOptions {
            Title = "Inception",
            Year = 2010,
            Imdb = "tt1375666",
            Id = "fm_c2ui8qx5",
            Limit = 1,
            Cast = true
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Movie Lookup API documentation is found here: [https://docs.apiverve.com/ref/movielookup](https://docs.apiverve.com/ref/movielookup?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Movie Lookup API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.MovieLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MovieLookupQueryOptions {
            Title = "Inception",
            Year = 2010,
            Imdb = "tt1375666",
            Id = "fm_c2ui8qx5",
            Limit = 1,
            Cast = true
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.MovieLookup;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MovieLookupQueryOptions {
            Title = "Inception",
            Year = 2010,
            Imdb = "tt1375666",
            Id = "fm_c2ui8qx5",
            Limit = 1,
            Cast = true
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.MovieLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MovieLookupQueryOptions {
            Title = "Inception",
            Year = 2010,
            Imdb = "tt1375666",
            Id = "fm_c2ui8qx5",
            Limit = 1,
            Cast = true
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.MovieLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new MovieLookupQueryOptions {
            Title = "Inception",
            Year = 2010,
            Imdb = "tt1375666",
            Id = "fm_c2ui8qx5",
            Limit = 1,
            Cast = true
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new MovieLookupQueryOptions {
    Title = "Inception",
    Year = 2010,
    Imdb = "tt1375666",
    Id = "fm_c2ui8qx5",
    Limit = 1,
    Cast = true
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new MovieLookupQueryOptions {
    Title = "Inception",
    Year = 2010,
    Imdb = "tt1375666",
    Id = "fm_c2ui8qx5",
    Limit = 1,
    Cast = true
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new MovieLookupQueryOptions {
    Title = "Inception",
    Year = 2010,
    Imdb = "tt1375666",
    Id = "fm_c2ui8qx5",
    Limit = 1,
    Cast = true
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new MovieLookupQueryOptions {
    Title = "Inception",
    Year = 2010,
    Imdb = "tt1375666",
    Id = "fm_c2ui8qx5",
    Limit = 1,
    Cast = true
};

using (var apiClient = new MovieLookupAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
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

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
