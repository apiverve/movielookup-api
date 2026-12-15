/**
 * Basic Example - Movie Lookup API
 *
 * This example demonstrates how to use the Movie Lookup API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const movielookupAPI = require('../index.js');

// Initialize the API client
const api = new movielookupAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  title: "Inception",
  year: 2010,
  imdb: "tt1375666",
  id: "fm_c2ui8qx5",
  limit: 1,
  cast: false
};

// Make the API request using callback
console.log('Making request to Movie Lookup API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
