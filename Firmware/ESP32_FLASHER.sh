#!/bin/bash

# Check if the serial port is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: ./ESP32_FLASHER.sh <COM_PORT>"
    exit 1
fi

PORT=$1
FIRMWARE=RTK_mosaic-X5_Firmware/build/RTK_mosaic-X5_Firmware.bin
BOOTLOADER=RTK_mosaic-X5_Firmware/build/bootloader/bootloader.bin
PARTITIONS=RTK_mosaic-X5_Firmware/build/partition_table/partition-table.bin

echo "========================================"
echo "      ESP32 Batch Programming Mode      "
echo "========================================"
echo "Firmware : $FIRMWARE"
echo "Bootloader: $BOOTLOADER"
echo "Partitions: $PARTITIONS"
echo "Port     : $PORT"
echo "========================================"
echo ""


# Wait for the user to press any key
read -n 1 -s -r -p "Connect to the CONFIG ESP32 USB slot; then, press ANY KEY to start flashing..."
echo ""
echo "Flashing board..."

./esptool --chip esp32 --port "$PORT" --baud 460800 --before default-reset --after hard-reset write-flash -z --flash-mode dio --flash-freq 40m --flash-size 4MB 0x1000 "$BOOTLOADER" 0x8000 "$PARTITIONS" 0x10000 "$FIRMWARE"

# Check if the esptool command was successful
if [ $? -eq 0 ]; then
    echo -e "\n✅ Flashing SUCCESSFUL."
else
    echo -e "\n❌ Flashing FAILED. Please check the connection."
fi

echo "Disconnect the board."
echo "----------------------------------------"
