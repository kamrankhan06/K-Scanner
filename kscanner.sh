#!/bin/bash

# K-Scanner - My First Recon Tool
# Author: Kamran Riaz

# Colors for cool output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RESET='\033[0m'

clear
echo -e "${RED}"
echo "  _  __                                   "
echo " | |/ /___  ___ __ _ _ __  _ __   ___ _ _ "
echo " | ' // __|/ __/ _\` | '_ \| '_ \ / _ \ '__|"
echo " | . \\__ \ (_| (_| | | | | | | |  __/ |   "
echo " |_|\_\___/\___\__,_|_| |_|_| |_|\___|_|   "
echo -e "${RESET}"
echo -e "${BLUE}[*] K-Scanner: Custom Recon Tool${RESET}"
echo -e "${BLUE}[*] Developed by: Kamran Riaz${RESET}"
echo "------------------------------------------------"

# Step 1: Cleaning old result files so they don't mix up
echo -e "${BLUE}[*] Cleaning up old scan results...${RESET}"
rm -f ports.txt dirs.txt vulns.txt
sleep 1

# Step 2: Asking user for website
echo -e "${GREEN}[?] Which website do you want to scan? (e.g. http://testphp.vulnweb.com): ${RESET}"
read website

# I need to remove http:// or https:// for Nmap to work correctly
clean_url=$(echo $website | sed 's/http:\/\///' | sed 's/https:\/\///')

echo -e "\n${BLUE}[+] Target set to: $clean_url ${RESET}"
echo "Starting engines..."
sleep 2

# --- PHASE 1: Port Scanning ---
echo -e "\n${GREEN}[1] Checking Open Ports (Nmap)${RESET}"
echo "Running fast scan..."
nmap -F $clean_url -oN ports.txt
echo -e "${BLUE} > Ports saved to 'ports.txt'${RESET}"

# --- PHASE 2: Directory Busting ---
echo -e "\n${GREEN}[2] Finding Hidden Directories (Feroxbuster)${RESET}"
echo "Scanning for hidden files (1 min limit)..."
feroxbuster -u $website --time-limit 1m --no-state -o dirs.txt
echo -e "${BLUE} > Directory list saved to 'dirs.txt'${RESET}"

# --- PHASE 3: Vulnerability Scanning ---
echo -e "\n${GREEN}[3] Hunting for Bugs (Nuclei)${RESET}"
echo "Checking for common vulnerabilities..."
nuclei -u $website -o vulns.txt
echo -e "${BLUE} > Vulnerabilities saved to 'vulns.txt'${RESET}"

# --- FINISH ---
echo -e "\n${RED}[!] ALL SCANS FINISHED! [!]${RESET}"
echo -e "${GREEN}Good luck finding bugs, Kamran!${RESET}"
echo "------------------------------------------------"
ls -lh ports.txt dirs.txt vulns.txt
