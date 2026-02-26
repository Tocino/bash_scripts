#!/bin/sh

#This Script is for use with Multipass application.
#Stop all running VMs, delete them, then purge any relavent volumes.

myList=$(multipass list --format csv | awk -F "," '{print $1}' | tail -n +2)

for item in $myList 
do
	multipass stop "$item"
	multipass delete "$item"
done

multipass purge
