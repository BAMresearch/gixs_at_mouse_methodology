# 9. data processing and data management

- preprocessing using [MOUSEDataPipeline](https://github.com/BAMresearch/MOUSEDataPipeline) on rundeck
  + GIXS:
    * for processing in DAWN: job [`GI/preprocess GIXS measurement`](rundeck.host/project/AutoProc_MOUSEData/job/show/b79928ff-a7be-4b1e-813b-c86f2a20b2ed)
    * for processing with MoDaCor: job [`GI/preprocess GIXS measurement for MoDaCor`](rundeck.host/project/AutoProc_MOUSEData/job/show/68ec2516-66e1-407e-b0a3-a214ba080005)
  + XRR: job [`GI/process reflectivity measurement`](rundeck.host/project/AutoProc_MOUSEData/job/show/b05010c0-31a8-4cfd-8819-928930dbf159) From raw files to a stacked file containing the reflectivity data

  Both use the `scan_processing` branch of MOUSEDataPipeline which is
  at
  `/vsi-db/Measurements/SAXS002/processingCode/MOUSEDataPipeline_scan_processing/`.
- processing:
  + using DAWN (same as for transmission scattering)
  + using MoDaCor: job [`GI/process GIXS with MoDaCor`](rundeck.host/project/AutoProc_MOUSEData/job/show/810cf7a8-4469-4a2f-b18d-fc91e5df95a6) using branch `gi_geometry`


![Mermaid diagram of the processing pipeline](/ox-hugo/mermaidflow.png)
caption: mermaid diagram

next step: [10 data visualisation and analysis]("20260320164745-10_data_visualisation_and_analysis")
