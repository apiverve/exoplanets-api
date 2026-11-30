using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.Exoplanets
{
    /// <summary>
    /// Query options for the Exoplanets API
    /// </summary>
    public class ExoplanetsQueryOptions
    {
        /// <summary>
        /// Planet name, e.g. Kepler-22 b or Proxima Cen b; spacing, case and hyphens are ignored. A host star name lists its planets
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// Host star name, e.g. TRAPPIST-1, to list every planet in that system innermost first
        /// </summary>
        [JsonProperty("host")]
        public string Host { get; set; }

        /// <summary>
        /// Discovery method filter: transit, radial velocity (rv), imaging, microlensing, astrometry, transit timing variations, eclipse timing variations, pulsar timing, pulsation timing variations, orbital brightness modulation or disk kinematics
        /// </summary>
        [JsonProperty("method")]
        public string Method { get; set; }

        /// <summary>
        /// Discovery year filter, e.g. 2016
        /// </summary>
        [JsonProperty("year")]
        public int? Year { get; set; }

        /// <summary>
        /// Planet type filter: terrestrial, super-earth, neptune-like or gas giant
        /// </summary>
        [JsonProperty("type")]
        public string Type { get; set; }

        /// <summary>
        /// true lists only planets in the optimistic habitable zone (0.32 to 1.78 times Earth's sunlight); false only those outside it
        /// </summary>
        [JsonProperty("habitable")]
        public bool? Habitable { get; set; }

        /// <summary>
        /// Maximum planets to return, 1 to 100. Free plans get up to 10
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
