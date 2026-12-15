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
        /// Planet name, e.g. Kepler-22 b, Proxima Cen b or Proxima Centauri b; spacing, case and hyphens are ignored, and spelled-out constellation and Greek letter names (51 Pegasi b, Epsilon Eridani b) are read as the archive's abbreviations. A host star name lists its planets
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
        /// Planet type filter: terrestrial, super-earth, neptune-like, gas giant, or hot jupiter (a gas giant with an orbit under 10 days)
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
