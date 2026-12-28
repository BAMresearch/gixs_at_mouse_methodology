:PROPERTIES:
:ID:       a5b0d16d-0041-43d7-82d3-a7f364d7ebcc
:END:
#+title: home stage positions
#+hugo_base_dir: ../Software/quartz
#+hugo_section: 

send "OR" command to the motors:
=printf "4OR\r\n" | nc 172.17.1.14 4007 -w 1=

* GISAXS
Home in this order to avoid collisions:
|   | newport controller command | motor name |
| 1 | 4OR                        | ysam       |
| 2 | 3OR                        | yawgi      |
| 3 | 2OR                        | rollgi     |
| 4 | 1OR                        | pitchgi    |

* SAXS
| newport controller command | motor name |
| 4OR                        | ysam       |
| 5OR                        | zsam       |
