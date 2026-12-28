# switch to SAXS stages

1. remove and store samples
2. park motors:
   - `caproto-put newport1:ysam -70`
   - `caproto-put mc0:zheavy 1`
3. *depower newport motor controllers*
4. unplug ysam motor cable
5. move GISAXS stage to the upstream kinematic feet and SAXS stage to the middle
6. reconnect ysam
7. power newport motor controllers
8. stop sample-stage related IOCs and restart for GISAXS
   - `sudo manage-iocs stop newport`
   - `sudo manage-iocs start newport`
9. [home stage positions](20260825102912-home_stage_positions.md)
10. *set detx limit -170*
    `caproto-put ims:detx.LLM -170` from -1
11. mount samples
12. evacuate
