# 4. instrument configuration and control

- [switch to GISAXS stages](20260323140021-switch_to_gisaxs_stages.md)
- required services/IOCs (`sudo manage-iocs`)
  + `dectris_eiger` with ROIStat1:1 enabled
  + `ims`
  + `newport`
  + `source_cu` and/or `source_mo`
  + `Trinamic_TMCL_IOC`
    * ensure `mc0:zheavy` and `mc0:zheavy.RBV` agree, if needed run `~/set_motor_calibration.sh mc0:zheavy <RBV>`
    * if the motor controller was of, the parking position is 1
- ensure all motors are in `~/code/logbook2mouse/protocols/setup.py`
- program measurements in Logbook_MOUSE:
  + alignment: parameter samplelength
  + reflectivity and GISAXS protocols require parameter
    `alignment_batch` to control the angle of incidence
- configurations
  + numbers begin with "10" (Cu) or "20" (Mo)
  + most are derived from corresponding SAXS configurations (remove
    "0") by removing the beam stop and setting `detz = 45`.
  + more on [Bayesian optimization of slit settings](20260825121550-bayesian_optimization_of_slit_settings.md)
- SD calibration:
  + example logbook lines for the measurement:
    | Convert to script | Series date | Proposal number | Sample ID | Instrument Operator | batch number | Instr. Background Date | Instr. Background Batch number | Disp. Background Date | Disp. Background File number | Displaced Volume Correction | Sample thickness | Sample pos | Measurement Protocol         | Processing pipeline file | Notes                     | Est. Measurement time | END OF FIXED SECTION | Protocol keyword-value combination 1 | Protocol keyword-value combination 1 | Protocol keyword-value combination 2 | Protocol keyword-value combination 2 | Protocol keyword-value combination 3 | Protocol keyword-value combination 3 | Protocol keyword-value combination 4 | Protocol keyword-value combination 4 |
    |---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           19 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   30 | incident_angle                       | 0,15                                 | alignment_batch                      |                                    1 |
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           20 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   15 | incident_angle                       | 0,15                                 | alignment_batch                      |                                    1 |
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           21 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   15 | incident_angle                       | 0,25                                 | alignment_batch                      |                                    1 |
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           22 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   15 | incident_angle                       | 0,35                                 | alignment_batch                      |                                    1 |
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           23 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   15 | incident_angle                       | 0,45                                 | alignment_batch                      |                                    1 |
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           24 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   15 | incident_angle                       | 0,55                                 | alignment_batch                      |                                    1 |
    |                 1 |  2026-02-09 |         2026009 |         3 | ahoerman            |           25 |             2026-02-09 |                              1 |                       |                              |                           1 | 100,0E-6         | Cu GI2     | 20260209_GI_triangulation.py | 20251010_nobg_logq.nxs   | Triangulation of Si wafer |                 21600 |                      | configuration                        |                                 1023 | steps                                |                                   15 | incident_angle                       | 0,65                                 | alignment_batch                      |                                    1 |
  + analysis using `https://github.com/ahoermann/sd-calibration-gi.git`, job on Rundeck: [GI/SD calibration](rundeck.host/project/AutoProc_MOUSEData/job/show/8759ae70-4d8e-441a-9c62-e66a6aae2a11)
- optional: start scan dashboard in a screen
  `cd ~/scan-using-epics-ioc/ && . .scanning_env/bin/activate && python scan_dashboard.py`
  Dashboard is served to [localhost:8050](http://localhost:8050/)
- after the experiment: [switch to SAXS stages](20260828113523-switch_to_saxs_stages.md)

next step: [5 sample alignment](20260320164452-5_sample_alignment.md)
