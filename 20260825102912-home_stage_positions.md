# home stage positions

send "OR" command to the motors:

    printf "4OR\r\n" | nc 172.17.1.14 4007 -w 1

## GISAXS {#gisaxs}

Home in this order to avoid collisions:

|   | newport controller command | motor name |
|---|----------------------------|------------|
| 1 | 4OR                        | ysam       |
| 2 | 3OR                        | yawgi      |
| 3 | 2OR                        | rollgi     |
| 4 | 1OR                        | pitchgi    |


## SAXS {#saxs}

| newport controller command | motor name |
|----------------------------|------------|
| 4OR                        | ysam       |
| 5OR                        | zsam       |
