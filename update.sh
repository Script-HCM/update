#!/bin/bash

# အရောင်သတ်မှတ်ချက်များ
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# စာသားအလှပြခြင်း
clear
echo -e "${CYAN}==============================================${NC}"
echo -e "${CYAN}   🚀  ADVANCED LINUX UPDATE SYSTEM         ${NC}"
echo -e "${CYAN}==============================================${NC}"

# Loading Animation လုပ်ဆောင်ချက်
spin() {
  spinner="/|\\-/|\\-"
  while :
  do
    for i in seq 0 7
    do
      echo -n "${spinner:$i:1}"
      echo -en "\010"
      sleep 0.1
    done
  done
}

# Step 1: Update
echo -e "\n${YELLOW}[1/3]${NC} 🔄 Updating Package Lists..."
sudo apt update -y > /dev/null 2>&1 & 
SPIN_PID=$!
spin &
SPIN_ANIM_PID=$!
wait $SPIN_PID
kill $SPIN_ANIM_PID
echo -e "${GREEN}✔ Update Done!${NC}"

# Step 2: Upgrade
echo -e "\n${YELLOW}[2/3]${NC} 📦 Upgrading System (Please wait)..."
sudo apt upgrade -y
echo -e "${GREEN}✔ Upgrade Finished!${NC}"

# Step 3: Cleanup
echo -e "\n${YELLOW}[3/3]${NC} 🧹 Cleaning up unnecessary files..."
sudo apt autoremove -y > /dev/null 2>&1
sudo apt autoclean -y > /dev/null 2>&1
echo -e "${GREEN}✔ Cleanup Complete!${NC}"

echo -e "\n${CYAN}==============================================${NC}"
echo -e "${GREEN}✨ YOUR SYSTEM IS NOW FULLY UPDATED AND CLEAN!${NC}"
echo -e "${CYAN}==============================================${NC}\n"
