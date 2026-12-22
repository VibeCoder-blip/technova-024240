#!/bin/bash
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Disk Usage:"
df -h /
echo "Contents of /srv/technova:"
ls -la /srv/technova
