#!/usr/bin/env bash

POWER_SAMPLE="{\"load_status\": true, \"ac_watt\": 268, \"ac_va\": 299, \"configuration_changed\": false, \"mask_c\": \"b'00'\", \"charge_source\": [\"solar_charging\"], \"pv_amps\": 1, \"batt_discharge_amps\": 3, \"ac_freq\": 50.0, \"pv_volts\": 54.6, \"batt_volt_to_steady\": false, \"batt_volt\": 50.5, \"mask_b\": \"b'00'\", \"raw_status\": \"b'00010110'\", \"temp\": 36, \"batt_volt_scc\": 50.5, \"ssc_firmware_updated\": false, \"batt_capacity\": 83, \"pv_watts\": 0, \"load_percent\": 6, \"grid_volt\": 0.0, \"batt_charge_amps\": 0, \"sbu_priority_version\": false, \"grid_freq\": 0.0, \"ac_volt\": 230.0, \"bus_volt\": 406}"

RES1=$(echo $POWER_SAMPLE | tr -d \")

RES="{ \"channel\": \"m33ra2eb3WHwMhe7v\", \"text\": \"$RES1\" }"

echo $RES
curl -H "X-Auth-Token: ${X_AUTH_TOKEN:?set X_AUTH_TOKEN}" -H "X-User-Id: <user-id>" -H "Content-type:application/json" https://d-mars.tk/api/v1/chat.postMessage -k -d "$RES"

