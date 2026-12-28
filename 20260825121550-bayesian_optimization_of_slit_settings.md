:PROPERTIES:
:ID:       5e78c4a0-a792-4966-aa7e-afb5aaa79511
:END:
#+title: Bayesian optimization of slit settings
#+hugo_base_dir: ../Software/quartz
#+hugo_section: 

Slit, beamstop, and other motor positions can be optimized using the
[[https://git.bam.de/ahoerman/beam_optimization][beam_optimization]] tool. Its code is at
=ws8665-epics@ws8665-epics.zit.bam.de:~/beam_optimization= and it was
originally developed by Martin Radtke (6.3).

- typical call for a beam optimization:
  =python optbamlinecrlonly2.py -i MOUSE -t 1 -b 396.65376281538266 488.7886361703453 -m s1top s1bot s1hl s1hr s2top s2bot s2hl s2hr s3top s3bot s3hl s3hr -l 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 --cosmic_inside 0.0 --cosmic_outside 1.4e-05 --exploration_coefficient 0.001 soft_beam -d 1.0 -e 2 --arithmetic subtract=
  + select the motors to optimize
  + press "select" on the motors tab
  + start optimization

  #+caption: Motors tab for the optimization tool. Do not forget to press "select". 
  ![[file:ox-hugo/beam_optimization_screenshot_motors.png][Motors tab of the beam optimization tool.]]

  #+caption: Optimize tab for the optimization tool. 
  ![[file:ox-hugo/beam_optimization_screenshot_optimization.png][Optimize tab of the beam optimization tool.]]
  
- to replace a configuration trigger a measurement after optimization
  and copy the =im_craw.nxs= to
  =~/data/configurations/<configuration_number>.nxs=
- note on beam positions: to compensate for unevenness of the =detx=
  rails, beam positions were measured at different distances using the
  same collimation
  (=ws8665-epics@ws8665-epics.zit.bam.de:~/code/logbook2mouse/beam_positions_same_collimation.csv=,
  [2024-12-06 Fri]). Starting from the beam position at =detx=950=,
  targets for the beam position at different distances are stored in
  (=ws8665-epics@ws8665-epics.zit.bam.de:~/code/logbook2mouse/beam_positions_targets.csv=
  ([2024-12-06 Fri]).
- note on arithmetic behavior:
  + =subtract= produces high intensity but not a very clean beam
  + =divide= can produce reasonable intensity if the =cosmic-outside=
    level is set to a realistic value (maybe 0.5 cts/s/px or so) for
    the area around the beam (which is much higher than the actual
    level of cosmic radiation, 1.4e-5 cts/s/px)
  + further, experimental ways of calculating the cost function can be
    found in branch =experimental_arithmetic=.

  
