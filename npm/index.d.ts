declare module '@apiverve/exoplanets' {
  export interface exoplanetsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface exoplanetsResponse {
    status: string;
    error: string | null;
    data: ExoplanetsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface ExoplanetsData {
      query:    null | string;
      count:    number | null;
      returned: number | null;
      planets:  Planet[];
      dataAsOf: Date | null;
  }
  
  interface Planet {
      name:                 null | string;
      hostName:             null | string;
      letter:               null | string;
      discoveryMethod:      null | string;
      discoveryYear:        number | null;
      discoveryFacility:    null | string;
      discoveryTelescope:   null | string;
      discoveredFromSpace:  boolean | null;
      controversial:        boolean | null;
      transits:             boolean | null;
      orbitalPeriodDays:    number | null;
      semiMajorAxisAu:      number | null;
      eccentricity:         number | null;
      inclinationDeg:       number | null;
      radiusEarth:          number | null;
      radiusJupiter:        number | null;
      massEarth:            number | null;
      massJupiter:          number | null;
      massSource:           null | string;
      densityGcm3:          number | null;
      equilibriumTempK:     number | null;
      insolationEarth:      number | null;
      transitDurationHours: number | null;
      ra:                   number | null;
      dec:                  number | null;
      distanceParsecs:      number | null;
      vMagnitude:           number | null;
      planetType:           null | string;
      inHabitableZone:      boolean | null;
      distanceLightYears:   number | null;
      star:                 Star;
      system:               System;
  }
  
  interface Star {
      name:              null | string;
      spectralType:      null | string;
      temperatureK:      number | null;
      radiusSun:         number | null;
      massSun:           number | null;
      metallicity:       number | null;
      luminosityLogSun:  number | null;
      ageGYR:            number | null;
      surfaceGravityLog: number | null;
  }
  
  interface System {
      starCount:    number | null;
      planetCount:  number | null;
      moonCount:    number | null;
      circumbinary: boolean | null;
  }

  export default class exoplanetsWrapper {
    constructor(options: exoplanetsOptions);

    execute(callback: (error: any, data: exoplanetsResponse | null) => void): Promise<exoplanetsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: exoplanetsResponse | null) => void): Promise<exoplanetsResponse>;
    execute(query?: Record<string, any>): Promise<exoplanetsResponse>;
  }
}
