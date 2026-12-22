#!/bin/bash

# Check if the serial port is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: ./ESP32_FLASHER_ERASE.sh <COM_PORT>"
    exit 1
fi

PORT=$1

echo "========================================"
echo "      ESP32 Erase Flash                 "
echo "========================================"
echo "Port     : $PORT"
echo "========================================"
echo ""


# Wait for the user to press any key
read -n 1 -s -r -p "Connect to the CONFIG ESP32 USB slot; then, press ANY KEY to erase flash..."
echo ""
echo "Erasing flash..."

./esptool --chip esp32 --port "$PORT" --baud 460800 --before default-reset --after hard-reset erase-flash

# Check if the esptool command was successful
if [ $? -eq 0 ]; then
    echo -e "\n✅ Erase SUCCESSFUL."
else
    echo -e "\n❌ Erasing FAILED. Please check the connection."
fi

echo "Disconnect the board."
echo "----------------------------------------"
