# Exoplanets API

Exoplanets returns NASA Exoplanet Archive data for about 6,000 confirmed planets outside the solar system. Look one up by name, list a star system, or filter by discovery method, year, planet type or habitable zone. Every plan gets the discovery facts, orbital period, radius, mass, planet type and distance. Paid plans add orbit shape, temperatures, density, sunlight received, the habitable-zone flag and host star physics.

[![npm version](https://img.shields.io/npm/v/@apiverve/exoplanets.svg)](https://www.npmjs.com/package/@apiverve/exoplanets)

This is a JavaScript wrapper for the [Exoplanets API](https://apiverve.com/marketplace/exoplanets?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/exoplanets
```

Using yarn:
```shell
yarn add @apiverve/exoplanets
```

---

## Configuration

Before using the Exoplanets API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Exoplanets API documentation is found here: [https://docs.apiverve.com/ref/exoplanets](https://docs.apiverve.com/ref/exoplanets?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const exoplanetsAPI = require('@apiverve/exoplanets');
const api = new exoplanetsAPI({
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
  name: "Kepler-22 b",
  host: "TRAPPIST-1",
  method: "transit",
  year: 2016,
  type: "super-earth",
  habitable: true,
  limit: 25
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
  name: "Kepler-22 b",
  host: "TRAPPIST-1",
  method: "transit",
  year: 2016,
  type: "super-earth",
  habitable: true,
  limit: 25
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
  name: "Kepler-22 b",
  host: "TRAPPIST-1",
  method: "transit",
  year: 2016,
  type: "super-earth",
  habitable: true,
  limit: 25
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
    "query": "Kepler-22 b",
    "count": 1,
    "returned": 1,
    "planets": [
      {
        "name": "Kepler-22 b",
        "hostName": "Kepler-22",
        "letter": "b",
        "discoveryMethod": "Transit",
        "discoveryYear": 2011,
        "discoveryFacility": "Kepler",
        "discoveryTelescope": "0.95 m Kepler Telescope",
        "discoveredFromSpace": true,
        "controversial": false,
        "transits": true,
        "orbitalPeriodDays": 289.863876,
        "semiMajorAxisAu": 0.812,
        "eccentricity": 0.72,
        "inclinationDeg": 89.764,
        "radiusEarth": 2.1,
        "radiusJupiter": 0.1873,
        "massEarth": 9.1,
        "massJupiter": 0.02863,
        "massSource": "Mass",
        "densityGcm3": 5.2,
        "equilibriumTempK": 279,
        "insolationEarth": 1.013,
        "transitDurationHours": 7.415,
        "ra": 289.217205,
        "dec": 47.884143,
        "distanceParsecs": 194.642,
        "vMagnitude": 11.751,
        "planetType": "super-earth",
        "inHabitableZone": true,
        "distanceLightYears": 634.84,
        "star": {
          "name": "Kepler-22",
          "spectralType": "G5 V",
          "temperatureK": 5596,
          "radiusSun": 0.869,
          "massSun": 0.857,
          "metallicity": -0.255,
          "luminosityLogSun": -0.1902,
          "ageGyr": 7,
          "surfaceGravityLog": 4.443
        },
        "system": {
          "starCount": 1,
          "planetCount": 1,
          "moonCount": 0,
          "circumbinary": false
        }
      }
    ],
    "dataAsOf": "2026-11-28"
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
