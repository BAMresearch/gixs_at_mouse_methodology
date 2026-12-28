:PROPERTIES:
:ID:       1785aa9f-6e3e-44d4-95cf-aa0dda8ffe34
:END:
#+title: 9 data processing and data management
#+hugo_base_dir: ../Software/quartz
#+hugo_section: 

- preprocessing using [[https://github.com/BAMresearch/MOUSEDataPipeline][MOUSEDataPipeline]] on rundeck
  + GIXS:
    * for processing in DAWN: job [[https://scicat65.ddnss.de:4443/project/AutoProc_MOUSEData/job/show/b79928ff-a7be-4b1e-813b-c86f2a20b2ed][=GI/preprocess GIXS measurement=]]
    * for processing with MoDaCor: job [[https://scicat65.ddnss.de:4443/project/AutoProc_MOUSEData/job/show/68ec2516-66e1-407e-b0a3-a214ba080005][=GI/preprocess GIXS measurement for MoDaCor=]]
  + XRR: job [[https://scicat65.ddnss.de:4443/project/AutoProc_MOUSEData/job/show/b05010c0-31a8-4cfd-8819-928930dbf159][=GI/process reflectivity measurement=]] From raw files to a stacked file containing the reflectivity data

  Both use the =scan_processing= branch of MOUSEDataPipeline which is
  at
  =/vsi-db/Measurements/SAXS002/processingCode/MOUSEDataPipeline_scan_processing/=.
- processing:
  + using DAWN (same as for transmission scattering)
  + using MoDaCor: job [[https://scicat65.ddnss.de:4443/project/AutoProc_MOUSEData/job/show/810cf7a8-4469-4a2f-b18d-fc91e5df95a6][=GI/process GIXS with MoDaCor=]] using branch =gi_geometry= 
#+caption: mermaid diagram
![[file:ox-hugo/mermaidflow.png][Mermaid diagram of the processing pipeline]]




next step: [[id:8022d0a1-04d5-4ece-8652-b7d9b3d00668][10 data visualisation and analysis]]
