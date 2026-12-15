using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.MovieLookup
{
    /// <summary>
    /// Query options for the Movie Lookup API
    /// </summary>
    public class MovieLookupQueryOptions
    {
        /// <summary>
        /// Film title to search, e.g. Inception. Use title, imdb or id
        /// </summary>
        [JsonProperty("title")]
        public string Title { get; set; }

        /// <summary>
        /// Release year, to pick one of several films with the same title
        /// </summary>
        [JsonProperty("year")]
        public int? Year { get; set; }

        /// <summary>
        /// IMDb title id (tt1375666) or IMDb title URL
        /// </summary>
        [JsonProperty("imdb")]
        public string Imdb { get; set; }

        /// <summary>
        /// APIVerve film id from an earlier Movie Lookup or Filmography response (the id field)
        /// </summary>
        [JsonProperty("id")]
        public string Id { get; set; }

        /// <summary>
        /// Maximum films to return for a title search (1-10)
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }

        /// <summary>
        /// Return the full cast instead of the top 5
        /// </summary>
        [JsonProperty("cast")]
        public bool? Cast { get; set; }
    }
}
