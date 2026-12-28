# 6. X-ray reflectivity measurement

- by default we measure from $0.6^{\circ}$ to
  $0.1^{\circ}$ angle of incidence, using 101 points of 1 s
  exposure time each. This covers the critical angle and gives an idea
  of the thickness if it is well-defined.
- serious XRR measurements require longer exposure times, in
  particular for thin films. Up to 8 min per datapoint to an angle of
  $2^{\circ}$ were used in the past.
- example line from the logbook. `configuration` and `alignment_batch` (same YMD!) are obligatory parameters.
  | Convert to script | Series date | Proposal number | Sample ID | Instrument Operator | batch number | Instr. Background Date | Instr. Background Batch number | Disp. Background Date | Disp. Background File number | Displaced Volume Correction | Sample thickness | Sample pos | Measurement Protocol     | Processing pipeline file                | Notes      | Est. Measurement time | END OF FIXED SECTION | Protocol keyword-value combination 1 | Protocol keyword-value combination 1 | Protocol keyword-value combination 2 | Protocol keyword-value combination 2 | Protocol keyword-value combination 3 | Protocol keyword-value combination 3 | Protocol keyword-value combination 4 | Protocol keyword-value combination 4 | Protocol keyword-value combination 5 | Protocol keyword-value combination 5 | Protocol keyword-value combination 6 | Protocol keyword-value combination 6 |
  |-------------------|-------------|-----------------|-----------|---------------------|--------------|------------------------|--------------------------------|-----------------------|------------------------------|-----------------------------|------------------|------------|--------------------------|-----------------------------------------|------------|-----------------------|----------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|--------------------------------------|
  |                 1 |  2026-02-09 |         2026009 |         1 | ahoerman            |           35 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI1     | 20250209_reflectivity.py | 20250415_standard_absthickness_logq.nxs | HELP on Si |                 21600 |                      | configuration                        |                                 1023 | alignment_batch                      |                                    4 | duration                             |                                  300 | max_angle                            | 1,6                                  | points                               |                                   11 | min_angle                            | 1,2                                  |

  `alignment_batch` references the batch this sample was aligned in.

next step: [7 GIXS measurement](20260320164523-7_gixs_measurement.md)
