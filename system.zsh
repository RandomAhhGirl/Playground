#!/bin/zsh
#This script is for automating system maintance stuff
#I really have no idea on what I'm doing with this script
#The following is for typical system clean up
sudo pacman -Scc
paru -Scc
sudo rm -rf /home/ryley/.cache
sudo rm -rf /var/log/journal
sudo pacman -Qdt

#After cleaning up the system
sudo pacman -Syu
sudo tlp start
hyfetch
cowsay "System cleanup done :3"
timedatectl
#System maintance done :)
