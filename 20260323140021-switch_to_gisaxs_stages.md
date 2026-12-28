# switch to GISAXS stages

1. vent
2. remove sample holder for transmission experiments
3. move ysam to 70, zsam to -70
4. *depower newport motor controllers*
5. unplug ysam motor cable
6. move GISAXS stage to the downstream kinematic feet, reconnect ysam
7. power newport motor controllers
8. stop sample-stage related IOCs and restart for GISAXS
   - `sudo manage-iocs stop newport`
   - `sudo manage-iocs start newport`
9. [home stage positions](20260825102912-home_stage_positions.md)
10. *set detx limit -1*
    `caproto-put ims:detx.LLM -1` from -170
11. [mount samples](20260828132911-mount_samples.md)
12. evacuate
