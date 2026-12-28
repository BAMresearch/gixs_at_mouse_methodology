:PROPERTIES:
:ID:       d63f4189-e556-431a-b075-94f59be60a9c
:END:
#+title: 6 X-ray reflectivity measurement
#+hugo_base_dir: ../Software/quartz
#+hugo_section:
#+options: tex:t

- by default we measure from @@html:$0.6^{\circ}$@@ to
  @@html:$0.1^{\circ}$@@ angle of incidence, using 101 points of 1 s
  exposure time each. This covers the critical angle and gives an idea
  of the thickness if it is well-defined.
- serious XRR measurements require longer exposure times, in
  particular for thin films. Up to 8 min per datapoint to an angle of
  @@html:$2^{\circ}$@@ were used in the past.
- example line from the logbook. =configuration= and =alignment_batch= (same YMD!) are obligatory parameters.
  | Convert to script | Series date | Proposal number | Sample ID | Instrument Operator | batch number | Instr. Background Date | Instr. Background Batch number | Disp. Background Date | Disp. Background File number | Displaced Volume Correction | Sample thickness | Sample pos | Measurement Protocol     | Processing pipeline file                | Notes      | Est. Measurement time | END OF FIXED SECTION | Protocol keyword-value combination 1 | Protocol keyword-value combination 1 | Protocol keyword-value combination 2 | Protocol keyword-value combination 2 | Protocol keyword-value combination 3 | Protocol keyword-value combination 3 | Protocol keyword-value combination 4 | Protocol keyword-value combination 4 | Protocol keyword-value combination 5 | Protocol keyword-value combination 5 | Protocol keyword-value combination 6 | Protocol keyword-value combination 6 |
  |                 1 |  2026-02-09 |         2026009 |         1 | ahoerman            |           35 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI1     | 20250209_reflectivity.py | 20250415_standard_absthickness_logq.nxs | HELP on Si |                 21600 |                      | configuration                        |                                 1023 | alignment_batch                      |                                    4 | duration                             |                                  300 | max_angle                            | 1,6                                  | points                               |                                   11 | min_angle                            | 1,2                                  |

  =alignment_batch= references the batch this sample was aligned in.

next step: [[id:a8ec94c2-382a-444e-9a85-a2ce2257219f][7 GIXS measurement]]
