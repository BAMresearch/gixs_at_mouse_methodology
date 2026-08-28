:PROPERTIES:
:ID:       c927283a-7b26-4982-bfcb-9a7f57c40635
:END:
#+title: switch to GISAXS stages
#+hugo_base_dir: ../Software/quartz
#+hugo_section: 

1. vent
2. remove sample holder for transmission experiments
3. move ysam to 70, zsam to -70
4. *depower newport motor controllers*
5. unplug ysam motor cable
6. move GISAXS stage to the downstream kinematic feet, reconnect ysam
7. power newport motor controllers
8. stop sample-stage related IOCs and restart for GISAXS
   - =sudo manage-iocs stop newport=
   - =sudo manage-iocs start newport=
9. [[id:a5b0d16d-0041-43d7-82d3-a7f364d7ebcc][home stage positions]]
10. *set detx limit -1*
    =caproto-put ims:detx.LLM -1= from -170
11. [[id:39c98f07-e215-4a42-94e4-f3ef2c12a1da][mount samples]]
12. evacuate
