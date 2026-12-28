:PROPERTIES:
:ID:       aa8b4e50-ea9d-4c86-ad13-203a350d14d7
:END:
#+title: switch to SAXS stages
#+hugo_base_dir: ../Software/quartz
#+hugo_section: 

1. remove and store samples
2. park motors:
   - =caproto-put newport1:ysam -70=
   - =caproto-put mc0:zheavy 1=
3. *depower newport motor controllers*
4. unplug ysam motor cable
6. move GISAXS stage to the upstream kinematic feet and SAXS stage to the middle
7. reconnect ysam
8. power newport motor controllers
9. stop sample-stage related IOCs and restart for GISAXS
   - =sudo manage-iocs stop newport=
   - =sudo manage-iocs start newport=
10. [[id:a5b0d16d-0041-43d7-82d3-a7f364d7ebcc][home stage positions]]
11. *set detx limit -170*
    =caproto-put ims:detx.LLM -170= from -1
12. mount samples
13. evacuate
