/**
 * Basic Example - Exoplanets API
 *
 * This example demonstrates how to use the Exoplanets API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const exoplanetsAPI = require('../index.js');

// Initialize the API client
const api = new exoplanetsAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  name: "Kepler-22 b",
  host: "TRAPPIST-1",
  method: "transit",
  year: 2016,
  type: "super-earth",
  habitable: true,
  limit: 25
};

// Make the API request using callback
console.log('Making request to Exoplanets API...\n');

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
