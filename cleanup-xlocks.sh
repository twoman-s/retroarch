#!/bin/sh
# Remove stale X lock files before VNC starts
rm -f /tmp/.X*-lock
rm -f /tmp/.X11-unix/*
exit 0
